using System.Globalization;

namespace Z80Disassembler;

/// <summary>Parsed command-line arguments.</summary>
public sealed record CommandLine(string? InputPath, string? OutputPath, DisassemblyOptions Options, bool ShowHelp)
{
    public const string Usage = """
        Z80 disassembler

        Usage: Z80Disassembler <file> [options]

        Options:
          -o, --org <addr>      Load address of the first disassembled byte (default 0)
          -s, --start <offset>  File offset to start disassembling from (default 0)
          -l, --length <n>      Number of bytes to disassemble (default: to end of file)
              --labels          Replace in-range branch targets with labels (Lxxxx)
              --asm             Write source that Z80Assembler reassembles to the identical bytes
                                (address and bytes go in comments; non-standard encodings become DB)
              --out <file>      Write output to a file instead of the console
          -h, --help            Show this help

        Numbers may be decimal or hex ($C000, 0xC000, #C000 or C000h).
        """;

    /// <exception cref="ArgumentException">An option is unknown, missing its value, or out of range.</exception>
    /// <exception cref="FormatException">A number can't be parsed.</exception>
    public static CommandLine Parse(IReadOnlyList<string> args)
    {
        string? input = null, output = null;
        var options = new DisassemblyOptions();

        for (var i = 0; i < args.Count; i++)
        {
            var arg = args[i];
            string Value() => i + 1 < args.Count && args[i + 1].Length > 0
                ? args[++i]
                : throw new ArgumentException(
                    $"Missing value for {arg}. If you typed a $ number in PowerShell, quote it ('$C000') or use 0xC000 / C000h.");

            switch (arg)
            {
                case "-h" or "--help" or "/?":
                    return new CommandLine(input, output, options, ShowHelp: true);
                case "-o" or "--org":
                    options = options with { Org = ParseNumber(Value()) };
                    if (options.Org is < 0 or > 0xFFFF) throw new ArgumentException("--org must be between 0 and $FFFF");
                    break;
                case "-s" or "--start":
                    options = options with { Start = ParseNumber(Value()) };
                    break;
                case "-l" or "--length":
                    options = options with { Length = ParseNumber(Value()) };
                    break;
                case "--labels":
                    options = options with { Labels = true };
                    break;
                case "--asm":
                    options = options with { AssemblerSource = true };
                    break;
                case "--out":
                    output = Value();
                    break;
                default:
                    if (arg.StartsWith('-') && arg.Length > 1) throw new ArgumentException($"Unknown option {arg}");
                    if (input is not null) throw new ArgumentException("Only one input file may be given");
                    input = arg;
                    break;
            }
        }

        return new CommandLine(input, output, options, ShowHelp: false);
    }

    /// <summary>Parses decimal or hex: $C000, #C000, 0xC000 or C000h.</summary>
    public static int ParseNumber(string s)
    {
        s = s.Trim();
        if (s.StartsWith('$') || s.StartsWith('#')) return int.Parse(s[1..], NumberStyles.HexNumber, CultureInfo.InvariantCulture);
        if (s.StartsWith("0x", StringComparison.OrdinalIgnoreCase)) return int.Parse(s[2..], NumberStyles.HexNumber, CultureInfo.InvariantCulture);
        if (s.EndsWith('h') || s.EndsWith('H')) return int.Parse(s[..^1], NumberStyles.HexNumber, CultureInfo.InvariantCulture);
        return int.Parse(s, NumberStyles.Integer, CultureInfo.InvariantCulture);
    }
}
