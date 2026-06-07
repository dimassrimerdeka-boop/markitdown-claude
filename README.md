# markitdown-claude

> Convert any file (PDF, Word, Excel, PowerPoint, images, audio, web pages) to clean Markdown — right inside Claude Desktop and Claude Code.

Built on top of Microsoft's [markitdown](https://github.com/microsoft/markitdown) — this repo provides a ready-to-use MCP server setup and a Claude Code agent skill.

---

## What is this?

`markitdown-claude` is a thin integration layer that wires **Microsoft MarkItDown** into:

- **Claude Desktop** — as an MCP server (converts files on demand)
- **Claude Code** — as an agent skill (`/markitdown`)

### Why bother?

When you feed a raw PDF or Word doc to Claude, the model has to deal with binary noise, embedded fonts, and layout metadata. MarkItDown strips all of that and returns clean Markdown text — which means:

- Fewer tokens consumed
- More accurate responses
- Cleaner context for long documents

---

## Supported Formats

| Format | Examples |
|--------|----------|
| Documents | PDF, DOCX, PPTX, XLSX |
| Web | HTML, URLs |
| Data | CSV, JSON, XML |
| eBooks | EPUB |
| Images | PNG, JPG, BMP (with OCR) |
| Audio | MP3, WAV (with transcription) |

---

## Prerequisites

- Python 3.10+
- pip
- Claude Desktop or Claude Code CLI

---

## Quick Install

### Windows (PowerShell)

```powershell
.\install.ps1
```

### macOS / Linux

```bash
chmod +x install.sh && ./install.sh
```

### Manual

```bash
pip install markitdown-mcp
```

---

## Setup: Claude Desktop

### Step 1 — Install the MCP server

```bash
pip install markitdown-mcp
```

Verify it works:
```bash
markitdown-mcp --help
```

### Step 2 — Edit Claude Desktop config

Open the config file:

| OS | Path |
|----|------|
| Windows | `%APPDATA%\Claude\claude_desktop_config.json` |
| macOS | `~/Library/Application Support/Claude/claude_desktop_config.json` |
| Linux | `~/.config/Claude/claude_desktop_config.json` |

Add this block:

```json
{
  "mcpServers": {
    "markitdown": {
      "command": "markitdown-mcp",
      "args": []
    }
  }
}
```

> If the file already has other MCP servers, add `markitdown` inside the existing `mcpServers` object.

### Step 3 — Restart Claude Desktop

Quit completely (not just close the window), then reopen.

### Step 4 — Test it

In Claude Desktop, type:

```
Convert this file to markdown: file:///C:/Users/YourName/Documents/report.pdf
```

Or for a web page:

```
Convert this page to markdown: https://example.com
```

---

## Setup: Claude Code (Agent Skill)

Copy the skill file to your Claude skills directory:

```bash
# Windows
copy skills\markitdown.md %USERPROFILE%\.claude\skills\markitdown.md

# macOS / Linux
cp skills/markitdown.md ~/.claude/skills/markitdown.md
```

Then use it in any Claude Code session:

```
/markitdown path/to/file.pdf
```

Or just ask naturally:

```
Read and summarize this Excel file: sales_data.xlsx
```

---

## Usage Examples

### Claude Desktop

```
Please read this contract: file:///C:/Documents/contract.pdf
```

```
Summarize this report from the web: https://company.com/annual-report
```

```
Extract the table from: file:///C:/data/results.xlsx
```

### Claude Code

```bash
/markitdown report.pdf
/markitdown https://docs.example.com/api
/markitdown data.xlsx
```

---

## Troubleshooting

**`markitdown-mcp` command not found**

Find the full path and use it in config:
```powershell
# Windows
where markitdown-mcp

# macOS / Linux
which markitdown-mcp
```

Then update config:
```json
{
  "mcpServers": {
    "markitdown": {
      "command": "C:/Users/YourName/AppData/Local/Programs/Python/Python311/Scripts/markitdown-mcp.exe",
      "args": []
    }
  }
}
```

**OCR not working on images**

Install Tesseract OCR:
- Windows: [UB Mannheim Tesseract](https://github.com/UB-Mannheim/tesseract/wiki)
- macOS: `brew install tesseract`
- Linux: `sudo apt install tesseract-ocr`

**Audio transcription not working**

Install extra dependencies:
```bash
pip install markitdown-mcp[audio]
```

---

## License

MIT License — see [LICENSE](LICENSE).

This project is a wrapper/integration layer. The core conversion engine is [microsoft/markitdown](https://github.com/microsoft/markitdown), also MIT licensed.

---

## Credits

- [Microsoft MarkItDown](https://github.com/microsoft/markitdown) — the underlying conversion library
- [Model Context Protocol](https://modelcontextprotocol.io) — the protocol that makes this work with Claude
