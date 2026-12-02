# Python file counter MCP server

Uses Python 3.12+ and the [official MCP Python SDK](https://github.com/modelcontextprotocol/python-sdk).
Exposes exactly one tool, `count_python_files(directory: str) -> int`, over stdio.

Counts regular files whose names end in lowercase `.py`, recursively, including
hidden folders and virtual environments. Skips symbolic links and directory
junctions inside the tree. An explicitly supplied root path is resolved first.
An empty directory returns zero; missing paths, non-directories, and access errors
produce tool errors rather than partial counts. The tool only reads directory
entries and file metadata, and never opens source files or writes files.
The SDK represents the returned integer as structured content `{"result": N}`.

## Install

In PowerShell, from the repository root:

```powershell
python -m venv Week_08_Dissecting/Task_7/.venv
./Week_08_Dissecting/Task_7/.venv/Scripts/python.exe -m pip install -r Week_08_Dissecting/Task_7/requirements.txt
```

No API key, Node.js, or CLI extra is required. The existing root `.gitignore`
excludes `.venv/` and bytecode.

## Connect to Codex VS Code

Open Codex settings in the extension and choose **Open config.toml**, or manually
edit `C:/Users/Dima/.codex/config.toml`. Append the following table, retaining
existing settings (adjust absolute paths if you move the repository):

```toml
[mcp_servers.python_file_counter]
command = "C:/Users/Dima/Desktop/mAIN/ZS/SE4AI/du8/AI4SE_Labs_2026/Week_08_Dissecting/Task_7/.venv/Scripts/python.exe"
args = ["-B", "C:/Users/Dima/Desktop/mAIN/ZS/SE4AI/du8/AI4SE_Labs_2026/Week_08_Dissecting/Task_7/server.py"]
cwd = "C:/Users/Dima/Desktop/mAIN/ZS/SE4AI/du8/AI4SE_Labs_2026"
```

The extension launches the server automatically and communicates through stdin/stdout;
no port, URL, or separate terminal server is needed. Relative tool directory paths
resolve against `cwd`. Restart the Codex extension after saving.
A trusted project's `.codex/config.toml` can alternatively hold this table.
These are manual instructions; this example does not change Codex configuration.

## Test

After connecting, ask Codex:

> Use the python_file_counter MCP server's count_python_files tool to count
> Python files in .agents/skills. Call the tool rather than using the terminal.

The current skills contain only Markdown, so the expected count there is zero.
Then ask it to count `Week_06_Implementation/Assignments/Task_4` for a nonzero
result. Confirm that Codex shows an actual `count_python_files` tool call.

For a repeatable stdio check independent of Codex, run this from the repository
root in PowerShell after installing:

```powershell
@'
import asyncio
from pathlib import Path
import sys
import tempfile
from mcp import Client, StdioServerParameters

async def main():
    with tempfile.TemporaryDirectory() as folder:
        root = Path(folder)
        (root / "nested").mkdir()
        (root / "one.py").touch()
        (root / "nested" / "two.py").touch()
        (root / "notes.txt").touch()
        server = Path("Week_08_Dissecting/Task_7/server.py").resolve()
        params = StdioServerParameters(command=sys.executable, args=["-B", str(server)])
        async with Client(params) as client:
            tools = await client.list_tools()
            assert [tool.name for tool in tools.tools] == ["count_python_files"]
            result = await client.call_tool("count_python_files", {"directory": folder})
            assert not result.is_error, result
            assert result.structured_content == {"result": 2}, result
            print("PASS: one tool, recursive count = 2 over stdio")

asyncio.run(main())
'@ | ./Week_08_Dissecting/Task_7/.venv/Scripts/python.exe -B -
```

The check creates and removes temporary fixtures; the tool itself only reads them.
Also try an empty directory (zero), a missing path (error), and a file path
(error). Running `python server.py` directly waits for MCP messages, not typed
directory names; press Ctrl+C to stop it.

References: [SDK server transports](https://py.sdk.modelcontextprotocol.io/run/),
[Codex MCP configuration](https://learn.chatgpt.com/docs/extend/mcp).
