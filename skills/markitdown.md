# /markitdown

Convert a local file or URL to clean Markdown using the MarkItDown MCP server, then present the result to the user.

## Trigger phrases

- `/markitdown <path-or-url>`
- "read this PDF / Word / Excel / PowerPoint"
- "convert this file to markdown"
- "extract text from this document"
- "summarize this file: [path]"

## How to use this skill

1. Check whether the `markitdown` MCP server is available in the current session.
2. If available: call `convert_to_markdown` with the URI from the user's input.
   - Local file path → prefix with `file:///` (e.g. `file:///C:/docs/report.pdf`)
   - URL → pass as-is (e.g. `https://example.com/page`)
3. Return the converted Markdown to the user. If the user asked for a summary, summarize it. If they asked to analyze or extract, do that.
4. If the MCP server is NOT available: tell the user to install it first:
   ```
   pip install markitdown-mcp
   ```
   Then add to Claude Desktop config:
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

## Notes

- Supported formats: PDF, DOCX, XLSX, PPTX, HTML, EPUB, CSV, JSON, XML, PNG, JPG, MP3, WAV
- For image files: OCR is used automatically if Tesseract is installed
- For audio files: speech recognition is used automatically
- The tool exposes one function: `convert_to_markdown(uri: str)`
- URI scheme must be one of: `http:`, `https:`, `file:`, `data:`
