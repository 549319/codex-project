# Personal AI OS

A private, portable personal knowledge system for local-first notes, project continuity, and cross-AI context sharing.

## Principles
1. User-owned data: Markdown and ordinary files are the source of truth.
2. Local-first: keep the working vault on the Windows PC.
3. Portable: avoid vendor-specific formats for core knowledge.
4. Private by default: never publish credentials, API keys, tokens, identity documents, or private conversations.
5. Human-reviewed memory: AI may propose updates; durable facts are committed only after review.
6. Traceability: record source, date, confidence, and status for important claims.
7. Recoverability: maintain version history and independent backups.

## Repository map
- `00_Profile/`: user-approved profile and preferences.
- `01_Memory/`: durable facts, decisions, and lessons.
- `02_Knowledge/`: reusable notes and learning materials.
- `03_Projects/`: project briefs, status, decisions, and handoff notes.
- `04_AI_Context/`: platform-neutral instructions and AI-specific adapters.
- `05_Workflows/`: capture, review, backup, and recovery procedures.
- `06_Agency_Agents/`: optional specialist-agent catalog integration guide.
- `99_Templates/`: reusable Markdown templates.

## First setup
1. Clone this **private** repository to the Windows PC.
2. Open the local folder as an Obsidian vault.
3. Read `05_Workflows/SECURITY_AND_PRIVACY.md` and `05_Workflows/LOCAL_SETUP_WINDOWS.md`.
4. Fill profile templates gradually; do not bulk-import private chat history.
5. Review AI-proposed changes before committing them.

## Integration boundary
GitHub stores the repository; it does not automatically connect ChatGPT, Claude, Gemini, Obsidian, or local agents. Each AI platform needs an explicitly configured import, connector, MCP server, or file handoff. Never assume one platform can see another platform's conversations.
