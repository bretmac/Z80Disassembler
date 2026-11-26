namespace Z80Disassembler.Tests;

[TestFixture]
public class CommandLineTests
{
    [Test]
    public void Defaults()
    {
        var cmd = CommandLine.Parse(["game.bin"]);
        Assert.That(cmd.InputPath, Is.EqualTo("game.bin"));
        Assert.That(cmd.OutputPath, Is.Null);
        Assert.That(cmd.ShowHelp, Is.False);
        Assert.That(cmd.Options, Is.EqualTo(new DisassemblyOptions()));
    }

    [Test]
    public void AllOptions()
    {
        var cmd = CommandLine.Parse(["game.bin", "--org", "0x8000", "--start", "16", "--length", "$100", "--labels", "--asm", "--out", "game.asm"]);
        Assert.That(cmd.InputPath, Is.EqualTo("game.bin"));
        Assert.That(cmd.OutputPath, Is.EqualTo("game.asm"));
        Assert.That(cmd.Options, Is.EqualTo(new DisassemblyOptions
        {
            Org = 0x8000, Start = 16, Length = 0x100, Labels = true, AssemblerSource = true,
        }));
    }

    [Test]
    public void ShortOptions()
    {
        var cmd = CommandLine.Parse(["-o", "C000h", "-s", "2", "-l", "10", "x.bin"]);
        Assert.That(cmd.Options, Is.EqualTo(new DisassemblyOptions { Org = 0xC000, Start = 2, Length = 10 }));
        Assert.That(cmd.InputPath, Is.EqualTo("x.bin"));
    }

    [TestCase("-h")]
    [TestCase("--help")]
    [TestCase("/?")]
    public void Help(string arg) => Assert.That(CommandLine.Parse([arg]).ShowHelp, Is.True);

    [Test]
    public void NoArgumentsHasNoInput() => Assert.That(CommandLine.Parse([]).InputPath, Is.Null);

    [TestCase("49152", 49152)]
    [TestCase("$C000", 0xC000)]
    [TestCase("#C000", 0xC000)]
    [TestCase("0xC000", 0xC000)]
    [TestCase("0XC000", 0xC000)]
    [TestCase("C000h", 0xC000)]
    [TestCase("c000H", 0xC000)]
    [TestCase(" 10 ", 10)]
    public void ParseNumber(string text, int value) => Assert.That(CommandLine.ParseNumber(text), Is.EqualTo(value));

    [TestCase("C000")]
    [TestCase("$")]
    [TestCase("0xZZ")]
    public void ParseNumberRejectsInvalid(string text) =>
        Assert.Throws<FormatException>(() => CommandLine.ParseNumber(text));

    [Test]
    public void MissingValueExplainsPowerShellDollar()
    {
        // In PowerShell, an unquoted $C000 is an empty variable, so the value arrives as "" or not at all.
        var ex = Assert.Throws<ArgumentException>(() => CommandLine.Parse(["x.bin", "--org", ""]));
        Assert.That(ex!.Message, Does.Contain("quote it ('$C000')"));
        Assert.Throws<ArgumentException>(() => CommandLine.Parse(["x.bin", "--org"]));
    }

    [TestCase(new[] { "x.bin", "--frob" }, "Unknown option --frob")]
    [TestCase(new[] { "a.bin", "b.bin" }, "Only one input file may be given")]
    [TestCase(new[] { "x.bin", "--org", "0x10000" }, "--org must be between 0 and $FFFF")]
    [TestCase(new[] { "x.bin", "--out" }, "Missing value for --out")]
    public void Errors(string[] args, string message)
    {
        var ex = Assert.Throws<ArgumentException>(() => CommandLine.Parse(args));
        Assert.That(ex!.Message, Does.Contain(message));
    }

    [Test]
    public void ADashOnItsOwnIsAFileName() => Assert.That(CommandLine.Parse(["-"]).InputPath, Is.EqualTo("-"));
}
