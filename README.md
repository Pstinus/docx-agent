# DOC to DOCX Converter for macOS

Automatically converts `.doc` files dropped into your Downloads folder to `.docx` using Microsoft Word.

## Requirements

- **macOS** (tested on Ventura and later)
- **Microsoft Word** installed

## Install

```bash
./install.sh
```

## How It Works

Uses macOS Folder Actions to watch ~/Downloads. When a `.doc` file is added:

1. Microsoft Word opens and converts it to `.docx`
2. The original `.doc` file is deleted
3. A notification confirms the conversion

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
