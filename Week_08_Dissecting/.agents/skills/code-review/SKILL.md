---
name: code-review
description: Review source code for bugs, security issues, readability, and maintainability without modifying files.
---

# Code Review

When invoked:

1. Inspect the relevant source files.
2. Identify potential bugs and security vulnerabilities.
3. Check readability and maintainability.
4. Suggest improvements with file names and line references.
5. Recommend relevant tests.

Do not modify any files.

Return a concise Markdown report containing:
- Issues found
- Severity (High / Medium / Low)
- Recommended fixes
- Suggested tests