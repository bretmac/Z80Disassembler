using System.Text;

namespace Z80Disassembler;

/// <summary>What to disassemble and how to format it.</summary>
public sealed record DisassemblyOptions
{
    /// <summary>Address of the first disassembled byte.</summary>
    public int Org { get; init; }
    /// <summary>Offset into the data to start from.</summary>
    public int Start { get; init; }
    /// <summary>Number of bytes to disassemble; null means to the end of the data.</summary>
    public int? Length { get; init; }
    /// <summary>Replace branch targets that start an instruction with labels (Lxxxx).</summary>
    public bool Labels { get; init; }
    /// <summary>Write source that Z80Assembler reassembles to the identical bytes.</summary>
    public bool AssemblerSource { get; init; }
}

/// <summary>Disassembles a block of bytes into a listing or into assemblable source.</summary>
public static class Disassembler
{
    public static string Label(ushort address) => $"L{address:X4}";

    /// <summary>Decodes the range selected by <paramref name="options"/>, substituting labels if asked.</summary>
    /// <returns>The instructions and the set of addresses that have labels.</returns>
    public static (List<Instruction> Instructions, HashSet<ushort> Labels) Disassemble(byte[] data, DisassemblyOptions options)
    {
        var (start, end) = Range(data, options);
        var org = (ushort)options.Org;

        // Pass 1: decode everything to find instruction boundaries and branch targets.
        var instructions = Decode(data, start, end, org, null);

        var labels = new HashSet<ushort>();
        if (options.Labels)
        {
            var starts = instructions.Select(ins => ins.Address).ToHashSet();
            foreach (var ins in instructions)
                if (ins.Target is { } t && starts.Contains(t)) labels.Add(t);

            // Pass 2: re-decode with labels substituted for known targets.
            instructions = Decode(data, start, end, org, t => labels.Contains(t) ? Label(t) : Z80Decoder.Hex16(t));
        }

        return (instructions, labels);
    }

    /// <summary>Produces the complete output text: a header comment, then the listing or source.</summary>
    /// <param name="name">Shown in the header, normally the input file name.</param>
    public static string Render(byte[] data, DisassemblyOptions options, string name)
    {
        var (start, end) = Range(data, options);
        if (options.AssemblerSource && options.Org + (end - start) > 0x10000)
            throw new ArgumentException(
                $"--asm: {end - start} bytes at {Z80Decoder.Hex16((ushort)options.Org)} run past $FFFF, which can't be reassembled. " +
                "Use --length (or a lower --org) to stay within 64K.");

        var (instructions, labels) = Disassemble(data, options);

        var sb = new StringBuilder();
        sb.AppendLine($"; {name}  offset {start} length {end - start}  org {Z80Decoder.Hex16((ushort)options.Org)}");
        sb.AppendLine();
        if (options.AssemblerSource) WriteSource(sb, instructions, labels, (ushort)options.Org);
        else WriteListing(sb, instructions, labels);
        return sb.ToString();
    }

    private static (int Start, int End) Range(byte[] data, DisassemblyOptions options)
    {
        if (options.Org is < 0 or > 0xFFFF) throw new ArgumentException("--org must be between 0 and $FFFF");
        if (options.Start < 0 || options.Start > data.Length)
            throw new ArgumentException($"--start is outside the file (size {data.Length})");
        var end = options.Length is { } len ? Math.Min(data.Length, options.Start + Math.Max(0, len)) : data.Length;
        return (options.Start, end);
    }

    private static List<Instruction> Decode(byte[] data, int start, int end, ushort org, Func<ushort, string>? formatTarget)
    {
        var result = new List<Instruction>();
        var pos = start;
        while (pos < end)
        {
            var ins = Z80Decoder.Decode(data, pos, end, (ushort)(org + (pos - start)), formatTarget);
            result.Add(ins);
            pos += ins.Bytes.Length;
        }
        return result;
    }

    private static void WriteListing(StringBuilder sb, List<Instruction> instructions, HashSet<ushort> labels)
    {
        foreach (var ins in instructions)
        {
            if (labels.Contains(ins.Address)) sb.AppendLine(Label(ins.Address) + ":");
            sb.AppendLine($"{ins.Address:X4}  {HexBytes(ins),-12} {ins.Text}");
        }
    }

    // Assemblable source: instructions are indented, labels sit in column 0, and the address and
    // original bytes go in a trailing comment. Any instruction whose text would not assemble back to
    // exactly the same bytes is written as DB, with the decoded form kept in the comment.
    private static void WriteSource(StringBuilder sb, List<Instruction> instructions, HashSet<ushort> labels, ushort org)
    {
        sb.AppendLine($"        ORG {Z80Decoder.Hex16(org)}");
        sb.AppendLine();

        foreach (var ins in instructions)
        {
            if (labels.Contains(ins.Address)) sb.AppendLine(Label(ins.Address) + ":");

            var (code, note) = SplitComment(ins.Text);
            if (!ins.IsStandardEncoding)
            {
                note = note is null ? $"{code} (non-standard encoding)" : $"{code} ; {note}";
                code = "DB " + string.Join(",", ins.Bytes.Select(Z80Decoder.Hex8));
            }

            var comment = $"; {ins.Address:X4}  {HexBytes(ins)}";
            if (note is not null) comment += "  " + note;
            sb.AppendLine($"        {code,-24} {comment}");
        }
    }

    private static string HexBytes(Instruction ins) => string.Join(' ', ins.Bytes.Select(b => b.ToString("X2")));

    private static (string Code, string? Note) SplitComment(string text)
    {
        var k = text.IndexOf(" ; ", StringComparison.Ordinal);
        return k < 0 ? (text, null) : (text[..k], text[(k + 3)..]);
    }
}
