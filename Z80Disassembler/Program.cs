using Z80Disassembler;

try
{
    var cmd = CommandLine.Parse(args);
    if (cmd.ShowHelp)
    {
        Console.WriteLine(CommandLine.Usage);
        return 0;
    }
    if (cmd.InputPath is null)
    {
        Console.Error.WriteLine(CommandLine.Usage);
        return 1;
    }

    var text = Disassembler.Render(File.ReadAllBytes(cmd.InputPath), cmd.Options, Path.GetFileName(cmd.InputPath));
    if (cmd.OutputPath is null) Console.Write(text);
    else File.WriteAllText(cmd.OutputPath, text);
    return 0;
}
catch (Exception ex) when (ex is ArgumentException or FormatException or IOException or UnauthorizedAccessException)
{
    Console.Error.WriteLine("Error: " + ex.Message);
    return 1;
}
