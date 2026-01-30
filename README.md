# DOC to DOCX Converter for macOS

Automatically converts `.doc` files dropped into your Downloads folder to `.docx` using Microsoft Word.

## Why This Exists

**Atlassian Confluence exports pages as `.doc` files, but they're actually MHTML files with a `.doc` extension.** Many modern applications struggle to open these files correctly, and Microsoft Word itself handles them better when they're converted to the native `.docx` format.

This tool solves that problem automatically. When you export a Confluence page to Word and it lands in your Downloads folder, this converter:

1. Detects the new `.doc` file
2. Opens it in Microsoft Word
3. Saves it as a proper `.docx` file
4. Deletes the original `.doc` file
5. Shows a notification when done

No more manual "Open With → Save As" workflows.

## Requirements

- **macOS** (tested on Ventura and later)
- **Microsoft Word** installed

## Install

```bash
git clone https://github.com/Pstinus/docx-agent.git
cd docx-agent
./install.sh
```

## How It Works

Uses macOS Folder Actions to watch ~/Downloads. The conversion happens automatically whenever a `.doc` file appears—whether from Confluence, email attachments, or any other source.

## Uninstall

```bash
./uninstall.sh
```

## Managing

Open **Folder Actions Setup** (search in Spotlight) to:
- Enable/disable the converter
- See which folders have actions attached

## Troubleshooting

**Conversion not working?**
- Make sure Microsoft Word is installed in /Applications
- Try running `./install.sh` again

**Want to test manually?**
```bash
osascript "Convert DOC to DOCX.applescript" ~/Downloads/test.doc
```

## Keywords

Confluence Word export, Confluence MHTML, convert doc to docx, macOS doc converter, Atlassian Confluence export fix, Word document conversion, automatic file conversion, Folder Actions
