namespace Z80Disassembler;

/// <summary>A single decoded instruction.</summary>
/// <param name="Address">Address of the first byte of the instruction.</param>
/// <param name="Bytes">Raw bytes making up the instruction.</param>
/// <param name="Text">Mnemonic and operands.</param>
/// <param name="Target">Branch target for JP/JR/CALL/DJNZ/RST, if any.</param>
/// <param name="IsStandardEncoding">
/// False when these bytes are an alternative encoding of <paramref name="Text"/> (a redundant DD/FD prefix,
/// an ED alias such as ED 4C for NEG, ...). Assembling the text would then give different bytes.
/// </param>
public sealed record Instruction(ushort Address, byte[] Bytes, string Text, ushort? Target, bool IsStandardEncoding = true);

/// <summary>
/// Table-driven Z80 decoder covering the unprefixed, CB, ED, DD/FD and DDCB/FDCB
/// opcode spaces, including the undocumented instructions (IXH/IXL, SLL, etc.).
/// Opcodes are split into x/y/z/p/q fields:  x = bits 7-6, y = bits 5-3, z = bits 2-0,
/// p = bits 5-4, q = bit 3.
/// </summary>
public static class Z80Decoder
{
    private static readonly string[] R = ["B", "C", "D", "E", "H", "L", "(HL)", "A"];
    private static readonly string[] RP = ["BC", "DE", "HL", "SP"];
    private static readonly string[] RP2 = ["BC", "DE", "HL", "AF"];
    private static readonly string[] CC = ["NZ", "Z", "NC", "C", "PO", "PE", "P", "M"];
    private static readonly string[] Alu = ["ADD A,", "ADC A,", "SUB ", "SBC A,", "AND ", "XOR ", "OR ", "CP "];
    private static readonly string[] Rot = ["RLC", "RRC", "RL", "RR", "SLA", "SRA", "SLL", "SRL"];
    private static readonly string[] Im = ["0", "0/1", "1", "2", "0", "0/1", "1", "2"];
    private static readonly string[] Acc = ["RLCA", "RRCA", "RLA", "RRA", "DAA", "CPL", "SCF", "CCF"];
    private static readonly string[,] Block =
    {
        { "LDI", "CPI", "INI", "OUTI" },
        { "LDD", "CPD", "IND", "OUTD" },
        { "LDIR", "CPIR", "INIR", "OTIR" },
        { "LDDR", "CPDR", "INDR", "OTDR" },
    };

    public static string Hex8(byte b) => $"${b:X2}";
    public static string Hex16(ushort w) => $"${w:X4}";

    /// <summary>Decodes one instruction starting at <paramref name="offset"/>.</summary>
    /// <param name="data">The binary image.</param>
    /// <param name="offset">Offset into <paramref name="data"/> of the instruction.</param>
    /// <param name="end">Exclusive end offset; bytes at or beyond it are never read.</param>
    /// <param name="address">Z80 address corresponding to <paramref name="offset"/>.</param>
    /// <param name="formatTarget">Optional formatter for branch targets (e.g. to substitute labels).</param>
    public static Instruction Decode(byte[] data, int offset, int end, ushort address, Func<ushort, string>? formatTarget = null)
    {
        var ctx = new Context(data, offset, end, address, formatTarget ?? Hex16);
        string text;
        try
        {
            text = ctx.DecodeMain();
        }
        catch (TruncatedException)
        {
            // Not enough bytes left for a full instruction: emit what's left as data.
            ctx.Pos = end;
            ctx.Target = null;
            text = DataDirective(data.AsSpan(offset, end - offset)) + " ; truncated instruction";
        }

        return new Instruction(address, data[offset..ctx.Pos], text, ctx.Target, ctx.IsStandard);
    }

    private static string DataDirective(ReadOnlySpan<byte> bytes)
    {
        var parts = new string[bytes.Length];
        for (var i = 0; i < bytes.Length; i++) parts[i] = Hex8(bytes[i]);
        return "DB " + string.Join(",", parts);
    }

    private sealed class TruncatedException : Exception;

    private sealed class Context(byte[] data, int start, int end, ushort address, Func<ushort, string> formatTarget)
    {
        public int Pos = start;
        public ushort? Target;
        public bool IsStandard = true;

        /// <summary>"IX" or "IY" while decoding a DD/FD-prefixed instruction, else null.</summary>
        private string? _idx;

        /// <summary>Set when the DD/FD prefix actually changed the instruction (HL→IX, H→IXH, (HL)→(IX+d)).</summary>
        private bool _idxUsed;

        private string? UseIdx()
        {
            _idxUsed = true;
            return _idx;
        }

        private byte Next() => Pos < end ? data[Pos++] : throw new TruncatedException();
        private byte? Peek() => Pos < end ? data[Pos] : null;
        private readonly int _start = start;
        private ushort Pc => (ushort)(address + (Pos - _start));

        private string N() => Hex8(Next());

        private ushort Word()
        {
            var lo = Next();
            var hi = Next();
            return (ushort)(lo | (hi << 8));
        }

        private string NN() => Hex16(Word());

        private string AbsTarget()
        {
            var t = Word();
            Target = t;
            return formatTarget(t);
        }

        private string RelTarget()
        {
            var d = (sbyte)Next();
            var t = (ushort)(Pc + d);
            Target = t;
            return formatTarget(t);
        }

        private string Indexed()
        {
            _idxUsed = true;
            var d = (sbyte)Next();
            return Displacement(d);
        }

        private string Displacement(sbyte d) =>
            d < 0 ? $"({_idx}-{Hex8((byte)-d)})" : $"({_idx}+{Hex8((byte)d)})";

        /// <summary>8-bit register operand, with H/L/(HL) substituted under an index prefix.</summary>
        private string Reg(int i) => _idx is null
            ? R[i]
            : i switch
            {
                4 => UseIdx() + "H",
                5 => UseIdx() + "L",
                6 => Indexed(),
                _ => R[i],
            };

        private string Rp(int p) => p == 2 && _idx is not null ? UseIdx()! : RP[p];
        private string Rp2(int p) => p == 2 && _idx is not null ? UseIdx()! : RP2[p];
        private string HL => _idx is not null ? UseIdx()! : "HL";

        public string DecodeMain()
        {
            var text = DecodeInstruction();
            // A prefix that changed nothing (DD 00 = NOP) can't be reproduced by assembling the text.
            if (_idx is not null && !_idxUsed) IsStandard = false;
            return text;
        }

        private string DecodeInstruction()
        {
            var op = Next();

            if (op is 0xDD or 0xFD)
            {
                // A prefix followed by another prefix (or nothing) acts as a lone NOP-like byte.
                var following = Peek();
                if (following is null or 0xDD or 0xFD or 0xED)
                    return $"DB {Hex8(op)} ; ignored prefix";

                _idx = op == 0xDD ? "IX" : "IY";
                op = Next();
            }

            int x = op >> 6, y = (op >> 3) & 7, z = op & 7, p = y >> 1, q = y & 1;

            switch (x)
            {
                case 0:
                    switch (z)
                    {
                        case 0:
                            return y switch
                            {
                                0 => "NOP",
                                1 => "EX AF,AF'",
                                2 => "DJNZ " + RelTarget(),
                                3 => "JR " + RelTarget(),
                                _ => $"JR {CC[y - 4]},{RelTarget()}",
                            };
                        case 1:
                            return q == 0 ? $"LD {Rp(p)},{NN()}" : $"ADD {HL},{Rp(p)}";
                        case 2:
                            return (q, p) switch
                            {
                                (0, 0) => "LD (BC),A",
                                (0, 1) => "LD (DE),A",
                                (0, 2) => $"LD ({NN()}),{HL}",
                                (0, 3) => $"LD ({NN()}),A",
                                (1, 0) => "LD A,(BC)",
                                (1, 1) => "LD A,(DE)",
                                (1, 2) => $"LD {HL},({NN()})",
                                _ => $"LD A,({NN()})",
                            };
                        case 3:
                            return (q == 0 ? "INC " : "DEC ") + Rp(p);
                        case 4:
                            return "INC " + Reg(y);
                        case 5:
                            return "DEC " + Reg(y);
                        case 6:
                        {
                            var dst = Reg(y); // reads displacement first for (IX+d)
                            return $"LD {dst},{N()}";
                        }
                        default:
                            return Acc[y];
                    }

                case 1:
                    if (y == 6 && z == 6) return "HALT";
                    if (_idx is not null && (y == 6 || z == 6))
                    {
                        // When (IX+d) is involved, the other operand is the plain H/L register.
                        var mem = Indexed();
                        return y == 6 ? $"LD {mem},{R[z]}" : $"LD {R[y]},{mem}";
                    }
                    return $"LD {Reg(y)},{Reg(z)}";

                case 2:
                    return Alu[y] + Reg(z);

                default:
                    switch (z)
                    {
                        case 0:
                            return "RET " + CC[y];
                        case 1:
                            if (q == 0) return "POP " + Rp2(p);
                            return p switch
                            {
                                0 => "RET",
                                1 => "EXX",
                                2 => $"JP ({HL})",
                                _ => $"LD SP,{HL}",
                            };
                        case 2:
                            return $"JP {CC[y]},{AbsTarget()}";
                        case 3:
                            return y switch
                            {
                                0 => "JP " + AbsTarget(),
                                1 => DecodeCB(),
                                2 => $"OUT ({N()}),A",
                                3 => $"IN A,({N()})",
                                4 => $"EX (SP),{HL}",
                                5 => "EX DE,HL",
                                6 => "DI",
                                _ => "EI",
                            };
                        case 4:
                            return $"CALL {CC[y]},{AbsTarget()}";
                        case 5:
                            if (q == 0) return "PUSH " + Rp2(p);
                            return p switch
                            {
                                0 => "CALL " + AbsTarget(),
                                2 => DecodeED(),
                                // DD/FD are handled above; reaching here means a prefix chain we already rejected.
                                _ => throw new InvalidOperationException("Unexpected prefix"),
                            };
                        case 6:
                            return Alu[y] + N();
                        default:
                        {
                            var t = (ushort)(y * 8);
                            Target = t;
                            return "RST " + Hex8((byte)t);
                        }
                    }
            }
        }

        private string DecodeCB()
        {
            if (_idx is not null)
            {
                // DDCB d op / FDCB d op: displacement comes before the opcode.
                var d = (sbyte)Next();
                var mem = Displacement(d);
                var iop = Next();
                _idxUsed = true;
                int ix = iop >> 6, iy = (iop >> 3) & 7, iz = iop & 7;
                // BIT b,(IX+d) has eight encodings; only z=6 is the standard one.
                if (ix == 1 && iz != 6) IsStandard = false;
                // Undocumented forms with z != 6 also copy the result into a register.
                var copy = iz == 6 ? "" : "," + R[iz];
                return ix switch
                {
                    0 => $"{Rot[iy]} {mem}{copy}",
                    1 => $"BIT {iy},{mem}",
                    2 => $"RES {iy},{mem}{copy}",
                    _ => $"SET {iy},{mem}{copy}",
                };
            }

            var op = Next();
            int x = op >> 6, y = (op >> 3) & 7, z = op & 7;
            return x switch
            {
                0 => $"{Rot[y]} {R[z]}",
                1 => $"BIT {y},{R[z]}",
                2 => $"RES {y},{R[z]}",
                _ => $"SET {y},{R[z]}",
            };
        }

        private string DecodeED()
        {
            // An index prefix has no effect on ED instructions; the caller never sets _idx here
            // because DD/FD followed by ED is emitted as an ignored prefix.
            var op = Next();
            int x = op >> 6, y = (op >> 3) & 7, z = op & 7, p = y >> 1, q = y & 1;

            if (x == 1)
            {
                IsStandard = z switch
                {
                    3 => p != 2,                     // ED 63/6B duplicate LD (nn),HL / LD HL,(nn)
                    4 => y == 0,                     // NEG is ED 44; others are aliases
                    5 => y is 0 or 1,                // RETN ED 45, RETI ED 4D
                    6 => y is 0 or 2 or 3,           // IM 0/1/2 at ED 46/56/5E
                    7 => y < 6,                      // ED 77/7F act as NOP
                    _ => true,
                };
                return z switch
                {
                    0 => y == 6 ? "IN (C)" : $"IN {R[y]},(C)",
                    1 => y == 6 ? "OUT (C),0" : $"OUT (C),{R[y]}",
                    2 => (q == 0 ? "SBC HL," : "ADC HL,") + RP[p],
                    3 => q == 0 ? $"LD ({NN()}),{RP[p]}" : $"LD {RP[p]},({NN()})",
                    4 => "NEG",
                    5 => y == 1 ? "RETI" : "RETN",
                    6 => "IM " + Im[y],
                    _ => y switch
                    {
                        0 => "LD I,A",
                        1 => "LD R,A",
                        2 => "LD A,I",
                        3 => "LD A,R",
                        4 => "RRD",
                        5 => "RLD",
                        _ => "NOP ; undocumented ED",
                    },
                };
            }

            if (x == 2 && z <= 3 && y >= 4)
                return Block[y - 4, z];

            return $"DB $ED,{Hex8(op)} ; invalid ED opcode";
        }
    }
}
