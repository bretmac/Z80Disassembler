namespace Z80Disassembler.Tests;

/// <summary>
/// Regression tests: TestData/opcodes.bin holds every prefix and opcode combination (with positive and
/// negative displacements), and opcodes.lst / opcodes.asm are the saved listing and --labels --asm output.
/// To accept an intended change to the output, run the tests with the environment variable
/// Z80_UPDATE_REFERENCE=1: the reference files in the source folder are rewritten.
/// </summary>
[TestFixture]
public class ReferenceOutputTests
{
    private static string DataFile(string name) => Path.Combine(TestContext.CurrentContext.TestDirectory, "TestData", name);

    [TestCase("opcodes.lst", false, false)]
    [TestCase("opcodes.asm", true, true)]
    public void OutputMatchesReference(string reference, bool labels, bool asm)
    {
        var data = File.ReadAllBytes(DataFile("opcodes.bin"));
        var actual = Disassembler.Render(data, new DisassemblyOptions { Org = 0x8000, Labels = labels, AssemblerSource = asm }, "opcodes.bin");

        if (Environment.GetEnvironmentVariable("Z80_UPDATE_REFERENCE") == "1")
        {
            File.WriteAllText(Path.Combine(SourceTestDataDir(), reference), actual);
            Assert.Pass($"updated {reference}");
        }

        var expectedLines = File.ReadAllText(DataFile(reference)).ReplaceLineEndings("\n").Split('\n');
        var actualLines = actual.ReplaceLineEndings("\n").Split('\n');
        var first = Enumerable.Range(0, Math.Min(expectedLines.Length, actualLines.Length))
            .FirstOrDefault(i => expectedLines[i] != actualLines[i], -1);

        Assert.That(first, Is.EqualTo(-1),
            first < 0 ? "" : $"line {first + 1} differs:\n  expected: {expectedLines[first]}\n  actual:   {actualLines[first]}");
        Assert.That(actualLines, Has.Length.EqualTo(expectedLines.Length), "line count");
    }

    [Test]
    public void ReferenceCoversEveryStandardEncoding()
    {
        var data = File.ReadAllBytes(DataFile("opcodes.bin"));
        var (instructions, _) = Disassembler.Disassemble(data, new DisassemblyOptions());
        var standard = instructions.Where(i => i.IsStandardEncoding && !i.Text.StartsWith("DB ")).Select(i => i.Text).ToHashSet();
        var nonStandard = instructions.Count(i => !i.IsStandardEncoding);

        // Distinct instruction texts, ignoring operand values that vary with displacement and address.
        Assert.That(standard, Has.Count.GreaterThan(1100));
        Assert.That(nonStandard, Is.GreaterThan(400));
    }

    private static string SourceTestDataDir([System.Runtime.CompilerServices.CallerFilePath] string thisFile = "") =>
        Path.Combine(Path.GetDirectoryName(thisFile)!, "TestData");
}
