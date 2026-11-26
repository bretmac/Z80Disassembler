# Z80Disassembler

A Z80 disassembler (.NET 10) covering every opcode, including the undocumented ones. It writes either a listing or source that [Z80Assembler](../Z80Assembler) reassembles to the identical bytes.

```powershell
dotnet run --project Z80Disassembler -- game.bin --org 0x8000
```
```powershell
dotnet run --project Z80Disassembler -- game.bin --org 0x8000 --labels --asm --out game.asm
```

| Option | Meaning |
|---|---|
| `-o, --org <addr>` | Address of the first disassembled byte (default 0) |
| `-s, --start <offset>` / `-l, --length <n>` | Disassemble only part of the file |
| `--labels` | Show branch targets inside the range as labels (`L8000`), where they start an instruction |
| `--asm` | Write assemblable source. Each line's address and bytes go in a comment, and non-standard encodings become `DB` |
| `--out <file>` | Write to a file instead of the console |

Numbers can be decimal or hex: `0xC000`, `C000h`, `$C000` or `#C000`. In PowerShell an unquoted `$C000` is a variable, so quote it (`'$C000'`) or use one of the other forms.

## Non-standard encodings

Some byte sequences are a non-standard way of writing an instruction. Assembling the instruction text would give different bytes, so `--asm` writes these as `DB`, with the decoded instruction in the comment:

- a `DD`/`FD` prefix that changes nothing, such as `DD 00`
- ED duplicates of `NEG`, `RETN` and `IM`, and `ED 63` / `ED 6B`
- the undocumented `ED 77` / `ED 7F`
- the seven extra encodings of each `BIT n,(IX+d)`

`--asm` refuses an image that runs past `$FFFF`.

## Solution layout

| Path | Contents |
|---|---|
| `Z80Disassembler.sln` | Open in Visual Studio |
| `Z80Disassembler/` | `Z80Decoder` (decodes one instruction), `Disassembler` (listing and source output), `CommandLine` and the console entry point |
| `Z80Disassembler.Tests/` | NUnit tests |

```powershell
dotnet test Z80Disassembler.sln
```

To disassemble from code, call `Z80Decoder.Decode(data, offset, end, address)` for one instruction. For a whole block, call `Disassembler.Disassemble(data, options)` or `Disassembler.Render(data, options, name)`.

## Tests

| Fixture | What it covers |
|---|---|
| `DecoderTests` | Text for each opcode group: unprefixed, CB, ED, DD/FD, IXH/IXL, DDCB/FDCB with register copies. Also branch targets and 64K wrap, the standard-encoding flag, ignored prefixes, truncated instructions, and every prefix and opcode combination decoding to 1–4 bytes |
| `DisassemblerTests` | Listing and `--asm` formats, labels (only where an instruction starts), `--start`/`--length`, range errors, and the 64K guard |
| `CommandLineTests` | Every option, number formats, and argument errors |
| `ReferenceOutputTests` | `TestData/opcodes.bin` (every prefix and opcode combination) compared line for line with the saved `opcodes.lst` and `opcodes.asm` |

The round trip from disassembled source back to identical bytes is tested in `Z80Assembler.Tests`.

After an intended change to the output, run the tests with `Z80_UPDATE_REFERENCE=1` set to rewrite `opcodes.lst` and `opcodes.asm`. Check the diff, then run the tests again without it:

```powershell
$env:Z80_UPDATE_REFERENCE = "1"; dotnet test Z80Disassembler.sln; Remove-Item Env:Z80_UPDATE_REFERENCE
```
