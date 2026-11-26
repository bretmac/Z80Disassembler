namespace Z80Disassembler.Tests;

[TestFixture]
public class DisassemblerTests
{
    private static byte[] Bytes(string hex) => Convert.FromHexString(hex.Replace(" ", ""));

    private static string[] RenderLines(string hex, DisassemblyOptions options) =>
        Disassembler.Render(Bytes(hex), options, "test.bin").ReplaceLineEndings("\n").TrimEnd('\n').Split('\n');

    [Test]
    public void ListingFormat()
    {
        var lines = RenderLines("3E 12 C3 00 80", new DisassemblyOptions { Org = 0x8000 });
        Assert.That(lines, Is.EqualTo(new[]
        {
            "; test.bin  offset 0 length 5  org $8000",
            "",
            "8000  3E 12        LD A,$12",
            "8002  C3 00 80     JP $8000",
        }));
    }

    [Test]
    public void ListingWithLabels()
    {
        var lines = RenderLines("00 18 FD", new DisassemblyOptions { Org = 0x100, Labels = true });
        Assert.That(lines[2..], Is.EqualTo(new[]
        {
            "L0100:",
            "0100  00           NOP",
            "0101  18 FD        JR L0100",
        }));
    }

    [Test]
    public void LabelsOnlyWhereAnInstructionStarts()
    {
        // JR $0101 targets the middle of the LD at $0100, so it keeps the plain address.
        var lines = RenderLines("3E 00 18 FD", new DisassemblyOptions { Labels = true, Org = 0x100 });
        Assert.That(lines[2..], Is.EqualTo(new[]
        {
            "0100  3E 00        LD A,$00",
            "0102  18 FD        JR $0101",
        }));
    }

    [Test]
    public void TargetsOutsideTheRangeKeepTheirAddress()
    {
        var (instructions, labels) = Disassembler.Disassemble(Bytes("CD 00 C0"), new DisassemblyOptions { Labels = true });
        Assert.That(labels, Is.Empty);
        Assert.That(instructions.Single().Text, Is.EqualTo("CALL $C000"));
    }

    [Test]
    public void AssemblerSourceFormat()
    {
        var lines = RenderLines("00 DD 00 18 FB ED 00", new DisassemblyOptions { Org = 0x8000, Labels = true, AssemblerSource = true });
        Assert.That(lines[2..], Is.EqualTo(new[]
        {
            "        ORG $8000",
            "",
            "L8000:",
            "        NOP                      ; 8000  00",
            "        DB $DD,$00               ; 8001  DD 00  NOP (non-standard encoding)",
            "        JR L8000                 ; 8003  18 FB",
            "        DB $ED,$00               ; 8005  ED 00  invalid ED opcode",
        }));
    }

    [Test]
    public void AssemblerSourceKeepsNotesOnNonStandardEncodings()
    {
        var lines = RenderLines("ED 77", new DisassemblyOptions { AssemblerSource = true });
        Assert.That(lines[^1], Is.EqualTo("        DB $ED,$77               ; 0000  ED 77  NOP ; undocumented ED"));
    }

    [Test]
    public void StartAndLengthSelectARange()
    {
        var options = new DisassemblyOptions { Start = 2, Length = 2, Org = 0x4000 };
        var lines = RenderLines("FF FF 3E 12 FF FF", options);
        Assert.That(lines, Is.EqualTo(new[]
        {
            "; test.bin  offset 2 length 2  org $4000",
            "",
            "4000  3E 12        LD A,$12",
        }));
    }

    [Test]
    public void LengthPastEndOfDataIsClipped()
    {
        var (instructions, _) = Disassembler.Disassemble(Bytes("00 00"), new DisassemblyOptions { Length = 100 });
        Assert.That(instructions, Has.Count.EqualTo(2));
    }

    [Test]
    public void InstructionCutOffByLengthBecomesData()
    {
        var (instructions, _) = Disassembler.Disassemble(Bytes("00 C3 00 C0"), new DisassemblyOptions { Length = 3 });
        Assert.That(instructions.Select(i => i.Text), Is.EqualTo(new[] { "NOP", "DB $C3,$00 ; truncated instruction" }));
    }

    [Test]
    public void EmptyRangeHasOnlyTheHeader()
    {
        var lines = RenderLines("00", new DisassemblyOptions { Start = 1 });
        Assert.That(lines, Is.EqualTo(new[] { "; test.bin  offset 1 length 0  org $0000" }));
    }

    [Test]
    public void AssemblerSourcePastFFFFIsRefused()
    {
        var ex = Assert.Throws<ArgumentException>(() =>
            Disassembler.Render(new byte[0x20], new DisassemblyOptions { Org = 0xFFF0, AssemblerSource = true }, "x"));
        Assert.That(ex!.Message, Does.Contain("run past $FFFF"));
    }

    [Test]
    public void ListingPastFFFFWrapsAddresses()
    {
        var (instructions, _) = Disassembler.Disassemble(new byte[3], new DisassemblyOptions { Org = 0xFFFE });
        Assert.That(instructions.Select(i => i.Address), Is.EqualTo(new ushort[] { 0xFFFE, 0xFFFF, 0x0000 }));
    }

    [TestCase(-1)]
    [TestCase(3)]
    public void StartOutsideDataIsRefused(int start)
    {
        var ex = Assert.Throws<ArgumentException>(() => Disassembler.Disassemble(new byte[2], new DisassemblyOptions { Start = start }));
        Assert.That(ex!.Message, Does.Contain("--start is outside the file"));
    }

    [TestCase(-1)]
    [TestCase(0x10000)]
    public void OrgOutside64KIsRefused(int org) =>
        Assert.Throws<ArgumentException>(() => Disassembler.Disassemble(new byte[1], new DisassemblyOptions { Org = org }));
}
