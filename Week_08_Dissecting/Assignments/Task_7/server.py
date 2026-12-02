"""Local stdio MCP server with one read-only Python file counter."""

import os
from pathlib import Path
import stat

from mcp.server import MCPServer
from mcp.server.mcpserver.exceptions import ToolError
from mcp.types import ToolAnnotations


mcp = MCPServer("python-file-counter")


@mcp.tool(annotations=ToolAnnotations(read_only_hint=True, open_world_hint=False))
def count_python_files(directory: str) -> int:
    """Count regular .py files recursively in directory without changing files.

    Hidden directories are included. Symbolic links and directory junctions
    inside the tree are skipped. Relative paths use the server working directory.
    """
    if not directory.strip():
        raise ToolError("Provide a nonempty directory path.")

    try:
        root = Path(directory).expanduser().resolve(strict=True)
        if not root.is_dir():
            raise ToolError("The path must refer to a directory.")

        def fail_on_error(error: OSError) -> None:
            raise error

        total = 0
        for current, directories, filenames in os.walk(root, onerror=fail_on_error):
            directories[:] = [
                name for name in directories
                if not (Path(current) / name).is_symlink()
                and not (Path(current) / name).is_junction()
            ]
            for name in filenames:
                if name.endswith(".py"):
                    # lstat excludes symbolic links rather than following them.
                    if stat.S_ISREG((Path(current) / name).lstat().st_mode):
                        total += 1
        return total
    except (OSError, ValueError, RuntimeError) as error:
        raise ToolError(f"Cannot count Python files: {error}") from error


if __name__ == "__main__":
    mcp.run(transport="stdio")
