namespace Z80Disassembler.Tests;

[TestFixture]
public class DecoderTests
{
    private static byte[] Bytes(string hex) => Convert.FromHexString(hex.Replace(" ", ""));

    private static Instruction Decode(string hex, ushort address = 0x8000) =>
        Z80Decoder.Decode(Bytes(hex), 0, Bytes(hex).Length, address);

    private static string Text(string hex, ushort address = 0x8000) => Decode(hex, address).Text;

    [TestCase("00", "NOP")]
    [TestCase("01 34 12", "LD BC,$1234")]
    [TestCase("02", "LD (BC),A")]
    [TestCase("08", "EX AF,AF'")]
    [TestCase("09", "ADD HL,BC")]
    [TestCase("0A", "LD A,(BC)")]
    [TestCase("22 34 12", "LD ($1234),HL")]
    [TestCase("2A 34 12", "LD HL,($1234)")]
    [TestCase("32 34 12", "LD ($1234),A")]
    [TestCase("3A 34 12", "LD A,($1234)")]
    [TestCase("36 12", "LD (HL),$12")]
    [TestCase("3E FF", "LD A,$FF")]
    [TestCase("27", "DAA")]
    [TestCase("37", "SCF")]
    [TestCase("41", "LD B,C")]
    [TestCase("76", "HALT")]
    [TestCase("77", "LD (HL),A")]
    [TestCase("86", "ADD A,(HL)")]
    [TestCase("8F", "ADC A,A")]
    [TestCase("90", "SUB B")]
    [TestCase("9E", "SBC A,(HL)")]
    [TestCase("A0", "AND B")]
    [TestCase("AF", "XOR A")]
    [TestCase("B6", "OR (HL)")]
    [TestCase("BF", "CP A")]
    [TestCase("C0", "RET NZ")]
    [TestCase("C1", "POP BC")]
    [TestCase("C9", "RET")]
    [TestCase("D3 FE", "OUT ($FE),A")]
    [TestCase("D9", "EXX")]
    [TestCase("DB FE", "IN A,($FE)")]
    [TestCase("E3", "EX (SP),HL")]
    [TestCase("E9", "JP (HL)")]
    [TestCase("EB", "EX DE,HL")]
    [TestCase("F1", "POP AF")]
    [TestCase("F3", "DI")]
    [TestCase("F5", "PUSH AF")]
    [TestCase("F9", "LD SP,HL")]
    [TestCase("FB", "EI")]
    [TestCase("C6 12", "ADD A,$12")]
    [TestCase("D6 12", "SUB $12")]
    [TestCase("FE 12", "CP $12")]
    public void Unprefixed(string hex, string text) => Assert.That(Text(hex), Is.EqualTo(text));

    [TestCase("C3 00 C0", "JP $C000", 0xC000)]
    [TestCase("C2 00 C0", "JP NZ,$C000", 0xC000)]
    [TestCase("FA 34 12", "JP M,$1234", 0x1234)]
    [TestCase("CD 34 12", "CALL $1234", 0x1234)]
    [TestCase("EC 34 12", "CALL PE,$1234", 0x1234)]
    [TestCase("C7", "RST $00", 0x00)]
    [TestCase("FF", "RST $38", 0x38)]
    [TestCase("18 FE", "JR $8000", 0x8000)]
    [TestCase("18 00", "JR $8002", 0x8002)]
    [TestCase("18 7F", "JR $8081", 0x8081)]
    [TestCase("18 80", "JR $7F82", 0x7F82)]
    [TestCase("20 05", "JR NZ,$8007", 0x8007)]
    [TestCase("38 FB", "JR C,$7FFD", 0x7FFD)]
    [TestCase("10 FE", "DJNZ $8000", 0x8000)]
    public void BranchesReportTheirTarget(string hex, string text, int target)
    {
        var ins = Decode(hex);
        Assert.That(ins.Text, Is.EqualTo(text));
        Assert.That(ins.Target, Is.EqualTo((ushort)target));
    }

    [TestCase("00")]
    [TestCase("3E 12")]
    [TestCase("E9")]
    [TestCase("C9")]
    public void NonBranchesHaveNoTarget(string hex) => Assert.That(Decode(hex).Target, Is.Null);

    [Test]
    public void RelativeTargetsWrapAt64K()
    {
        Assert.That(Text("18 10", 0xFFF8), Is.EqualTo("JR $000A"));
        Assert.That(Text("18 F0", 0x0004), Is.EqualTo("JR $FFF6"));
    }

    [TestCase("CB 00", "RLC B")]
    [TestCase("CB 0E", "RRC (HL)")]
    [TestCase("CB 17", "RL A")]
    [TestCase("CB 19", "RR C")]
    [TestCase("CB 22", "SLA D")]
    [TestCase("CB 2B", "SRA E")]
    [TestCase("CB 34", "SLL H")]
    [TestCase("CB 3F", "SRL A")]
    [TestCase("CB 40", "BIT 0,B")]
    [TestCase("CB 7E", "BIT 7,(HL)")]
    [TestCase("CB 9F", "RES 3,A")]
    [TestCase("CB FF", "SET 7,A")]
    public void CbPrefix(string hex, string text) => Assert.That(Text(hex), Is.EqualTo(text));

    [TestCase("ED 40", "IN B,(C)")]
    [TestCase("ED 41", "OUT (C),B")]
    [TestCase("ED 42", "SBC HL,BC")]
    [TestCase("ED 43 34 12", "LD ($1234),BC")]
    [TestCase("ED 44", "NEG")]
    [TestCase("ED 45", "RETN")]
    [TestCase("ED 46", "IM 0")]
    [TestCase("ED 47", "LD I,A")]
    [TestCase("ED 4A", "ADC HL,BC")]
    [TestCase("ED 4B 34 12", "LD BC,($1234)")]
    [TestCase("ED 4D", "RETI")]
    [TestCase("ED 4F", "LD R,A")]
    [TestCase("ED 56", "IM 1")]
    [TestCase("ED 57", "LD A,I")]
    [TestCase("ED 5E", "IM 2")]
    [TestCase("ED 5F", "LD A,R")]
    [TestCase("ED 67", "RRD")]
    [TestCase("ED 6F", "RLD")]
    [TestCase("ED 70", "IN (C)")]
    [TestCase("ED 71", "OUT (C),0")]
    [TestCase("ED 72", "SBC HL,SP")]
    [TestCase("ED 7B 34 12", "LD SP,($1234)")]
    [TestCase("ED 78", "IN A,(C)")]
    [TestCase("ED 79", "OUT (C),A")]
    [TestCase("ED A0", "LDI")]
    [TestCase("ED A1", "CPI")]
    [TestCase("ED A2", "INI")]
    [TestCase("ED A3", "OUTI")]
    [TestCase("ED A8", "LDD")]
    [TestCase("ED B0", "LDIR")]
    [TestCase("ED B1", "CPIR")]
    [TestCase("ED B2", "INIR")]
    [TestCase("ED B3", "OTIR")]
    [TestCase("ED B8", "LDDR")]
    [TestCase("ED B9", "CPDR")]
    [TestCase("ED BA", "INDR")]
    [TestCase("ED BB", "OTDR")]
    public void EdPrefix(string hex, string text) => Assert.That(Text(hex), Is.EqualTo(text));

    [TestCase("ED 00", "DB $ED,$00 ; invalid ED opcode")]
    [TestCase("ED FF", "DB $ED,$FF ; invalid ED opcode")]
    [TestCase("ED 4E", "IM 0/1")]
    [TestCase("ED 77", "NOP ; undocumented ED")]
    public void EdUnusualOpcodes(string hex, string text) => Assert.That(Text(hex), Is.EqualTo(text));

    [TestCase("DD 21 34 12", "LD IX,$1234")]
    [TestCase("FD 21 34 12", "LD IY,$1234")]
    [TestCase("DD 22 34 12", "LD ($1234),IX")]
    [TestCase("DD 2A 34 12", "LD IX,($1234)")]
    [TestCase("DD 09", "ADD IX,BC")]
    [TestCase("DD 29", "ADD IX,IX")]
    [TestCase("FD 39", "ADD IY,SP")]
    [TestCase("DD 23", "INC IX")]
    [TestCase("DD 7E 05", "LD A,(IX+$05)")]
    [TestCase("DD 7E FB", "LD A,(IX-$05)")]
    [TestCase("DD 7E 80", "LD A,(IX-$80)")]
    [TestCase("DD 7E 7F", "LD A,(IX+$7F)")]
    [TestCase("FD 77 00", "LD (IY+$00),A")]
    [TestCase("DD 36 05 12", "LD (IX+$05),$12")]
    [TestCase("DD 66 05", "LD H,(IX+$05)")]
    [TestCase("DD 75 05", "LD (IX+$05),L")]
    [TestCase("DD 34 05", "INC (IX+$05)")]
    [TestCase("DD 86 05", "ADD A,(IX+$05)")]
    [TestCase("DD E1", "POP IX")]
    [TestCase("FD E5", "PUSH IY")]
    [TestCase("DD E3", "EX (SP),IX")]
    [TestCase("DD E9", "JP (IX)")]
    [TestCase("FD F9", "LD SP,IY")]
    public void IndexPrefix(string hex, string text) => Assert.That(Text(hex), Is.EqualTo(text));

    [TestCase("DD 24", "INC IXH")]
    [TestCase("DD 2D", "DEC IXL")]
    [TestCase("FD 26 12", "LD IYH,$12")]
    [TestCase("DD 60", "LD IXH,B")]
    [TestCase("DD 6C", "LD IXL,IXH")]
    [TestCase("FD 7D", "LD A,IYL")]
    [TestCase("DD 84", "ADD A,IXH")]
    [TestCase("FD BD", "CP IYL")]
    public void UndocumentedIndexHalves(string hex, string text) => Assert.That(Text(hex), Is.EqualTo(text));

    [TestCase("DD CB 05 06", "RLC (IX+$05)")]
    [TestCase("FD CB FB 3E", "SRL (IY-$05)")]
    [TestCase("DD CB 05 46", "BIT 0,(IX+$05)")]
    [TestCase("DD CB 05 86", "RES 0,(IX+$05)")]
    [TestCase("FD CB 05 FE", "SET 7,(IY+$05)")]
    [TestCase("DD CB 05 00", "RLC (IX+$05),B")]
    [TestCase("FD CB 05 FF", "SET 7,(IY+$05),A")]
    [TestCase("DD CB 05 85", "RES 0,(IX+$05),L")]
    [TestCase("DD CB 05 40", "BIT 0,(IX+$05)")]
    public void IndexedCb(string hex, string text) => Assert.That(Text(hex), Is.EqualTo(text));

    // ------------------------------------------------------------------ standard-encoding flag

    [TestCase("00")]
    [TestCase("ED 44")]
    [TestCase("ED 45")]
    [TestCase("ED 4D")]
    [TestCase("ED 46")]
    [TestCase("ED 56")]
    [TestCase("ED 5E")]
    [TestCase("ED 43 34 12")]
    [TestCase("ED 70")]
    [TestCase("ED 71")]
    [TestCase("ED 00")]
    [TestCase("DD 7E 05")]
    [TestCase("DD 24")]
    [TestCase("DD 09")]
    [TestCase("DD E9")]
    [TestCase("DD CB 05 46")]
    [TestCase("DD CB 05 00")]
    [TestCase("DD DD")]
    public void StandardEncodings(string hex) => Assert.That(Decode(hex).IsStandardEncoding, Is.True);

    [TestCase("ED 4C", "NEG")]
    [TestCase("ED 54", "NEG")]
    [TestCase("ED 55", "RETN")]
    [TestCase("ED 5D", "RETN")]
    [TestCase("ED 4E", "IM 0/1")]
    [TestCase("ED 66", "IM 0")]
    [TestCase("ED 76", "IM 1")]
    [TestCase("ED 7E", "IM 2")]
    [TestCase("ED 63 34 12", "LD ($1234),HL")]
    [TestCase("ED 6B 34 12", "LD HL,($1234)")]
    [TestCase("ED 77", "NOP ; undocumented ED")]
    [TestCase("DD 00", "NOP")]
    [TestCase("DD 41", "LD B,C")]
    [TestCase("FD 76", "HALT")]
    [TestCase("DD EB", "EX DE,HL")]
    [TestCase("DD C3 34 12", "JP $1234")]
    [TestCase("DD CB 05 40", "BIT 0,(IX+$05)")]
    [TestCase("FD CB 05 7F", "BIT 7,(IY+$05)")]
    public void NonStandardEncodings(string hex, string text)
    {
        var ins = Decode(hex);
        Assert.That(ins.Text, Is.EqualTo(text));
        Assert.That(ins.IsStandardEncoding, Is.False);
    }

    // ------------------------------------------------------------------ edge cases

    [TestCase("DD DD", "DB $DD ; ignored prefix")]
    [TestCase("DD FD", "DB $DD ; ignored prefix")]
    [TestCase("FD ED 44", "DB $FD ; ignored prefix")]
    [TestCase("DD", "DB $DD ; ignored prefix")]
    public void IgnoredPrefixIsASingleByte(string hex, string text)
    {
        var ins = Decode(hex);
        Assert.That(ins.Text, Is.EqualTo(text));
        Assert.That(ins.Bytes, Has.Length.EqualTo(1));
    }

    [TestCase("C3", "DB $C3 ; truncated instruction")]
    [TestCase("C3 00", "DB $C3,$00 ; truncated instruction")]
    [TestCase("DD CB 05", "DB $DD,$CB,$05 ; truncated instruction")]
    [TestCase("ED", "DB $ED ; truncated instruction")]
    [TestCase("18", "DB $18 ; truncated instruction")]
    public void TruncatedInstructionBecomesData(string hex, string text)
    {
        var ins = Decode(hex);
        Assert.That(ins.Text, Is.EqualTo(text));
        Assert.That(ins.Bytes, Is.EqualTo(Bytes(hex)));
        Assert.That(ins.Target, Is.Null);
    }

    [Test]
    public void DecodeNeverReadsPastEnd()
    {
        var data = Bytes("00 C3 00 C0");
        var ins = Z80Decoder.Decode(data, 1, 3, 0);
        Assert.That(ins.Text, Is.EqualTo("DB $C3,$00 ; truncated instruction"));
    }

    [Test]
    public void DecodeFromAnOffset()
    {
        var ins = Z80Decoder.Decode(Bytes("FF FF 3E 12"), 2, 4, 0x1234);
        Assert.That(ins.Address, Is.EqualTo(0x1234));
        Assert.That(ins.Text, Is.EqualTo("LD A,$12"));
        Assert.That(ins.Bytes, Is.EqualTo(Bytes("3E 12")));
    }

    [Test]
    public void TargetFormatterIsUsedForBranchTargets()
    {
        var data = Bytes("C3 00 C0");
        var ins = Z80Decoder.Decode(data, 0, data.Length, 0, t => $"label_{t:X4}");
        Assert.That(ins.Text, Is.EqualTo("JP label_C000"));
    }

    [TestCase(0x00, "$00")]
    [TestCase(0xAB, "$AB")]
    public void Hex8(int value, string text) => Assert.That(Z80Decoder.Hex8((byte)value), Is.EqualTo(text));

    [TestCase(0x0000, "$0000")]
    [TestCase(0xBEEF, "$BEEF")]
    public void Hex16(int value, string text) => Assert.That(Z80Decoder.Hex16((ushort)value), Is.EqualTo(text));

    /// <summary>Every prefix and opcode combination decodes to 1-4 bytes with some text.</summary>
    [Test]
    public void EveryOpcodeDecodes()
    {
        var count = 0;
        foreach (var prefix in new byte[][] { [], [0xCB], [0xED], [0xDD], [0xFD], [0xDD, 0xCB, 0x05], [0xFD, 0xCB, 0x05] })
        {
            for (var op = 0; op < 256; op++)
            {
                byte[] data = [.. prefix, (byte)op, 0x05, 0x34, 0x12];
                var ins = Z80Decoder.Decode(data, 0, data.Length, 0);
                Assert.That(ins.Bytes.Length, Is.InRange(1, 4), $"{Convert.ToHexString(data)}");
                Assert.That(ins.Text, Is.Not.Empty);
                count++;
            }
        }
        Assert.That(count, Is.EqualTo(7 * 256));
    }
}
