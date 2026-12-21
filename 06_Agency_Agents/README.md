# Agency Agents Integration

Updated: 2026-12-22

This module documents an optional specialist-agent catalog for use alongside Personal AI OS. It does not install or execute agents by itself.

## Upstream projects

- Agent catalog: https://github.com/msitarzewski/agency-agents
- Native installer/manager: https://github.com/msitarzewski/agency-agents-app
- Installer app site/releases: https://agencyagents.app/

The catalog contains specialist role definitions with responsibilities, workflows, constraints, and expected deliverables. The companion desktop app is a local-first browser/installer/manager for those definitions; it is not an agent runtime and does not replace the AI coding tool or model that executes tasks.

## Recommended use with this Personal AI OS

1. Read the root `AGENTS.md` and `00_Profile/PERSONAL_MEMORY.md` first.
2. Select only the specialist roles relevant to the current task; do not install the entire catalog by default.
3. Treat each specialist persona as a role-specific instruction set, not as an independent model, employee, or guaranteed expert.
4. Give each role the minimum project context and tool permissions needed.
5. Require a human-reviewable plan before destructive edits, publishing, spending, deployment, or changes to important data.
6. Have the lead agent consolidate results, resolve conflicts, run tests, and update the project's `STATUS.md` and `HANDOFF.md`.
7. Keep this repository's generic instructions separate from private project source code and personal data.

## Suggested specialist teams

| Workstream | Roles to look for in the upstream catalog | Expected review |
|---|---|---|
| PALE VECTOR game | Game Designer, Game Developer, QA / Test Engineer, Code Reviewer | Playable build, regression test results, known issues |
| Science videos | Content Strategist, Script Writer, Video Editor, Visual Designer | Scientific fact-check, rights check, subtitle and export review |
| 3D / GIS reconstruction | GIS / Geospatial specialist, 3D Artist, Technical Reviewer | Coordinate/data provenance, scale limitations, visual and geometry checks |
| Short fiction | Story Editor, Creative Writer, Editorial Reviewer | Originality, platform rules, AI disclosure requirements |
| Personal AI OS | Systems Architect, Automation Engineer, Security Reviewer | Least privilege, privacy, reproducible setup, backup/restore test |

Names above are role search suggestions, not a claim that every exact role exists in every release. Verify available agent names in the upstream catalog before installation.

## Codex integration

The upstream repository documents Codex custom agents as TOML files under `~/.codex/agents/`, generated and installed with its converter/installer scripts. Example upstream workflow:

```bash
./scripts/convert.sh --tool codex
./scripts/install.sh --tool codex
```

For Windows, follow the upstream project's current instructions for Git Bash or WSL, or use the official Agency Agents desktop app if preferred. Review the installer source and selected destinations before running it. Back up existing agent configuration first. Do not run downloaded scripts blindly.

## Companion desktop app: supported scope

The companion app repository documents native install targets including Codex, Claude Code, Gemini CLI, GitHub Copilot, Qwen Code, Cursor, OpenCode, and Osaurus. The upstream catalog supports additional integrations through scripts. Check the current release documentation because app-level install support and catalog-level integrations are not identical.

## Security and operational boundaries

- Upstream agent files are third-party instructions. Inspect them before use; they do not override this repository's privacy and safety rules.
- Do not provide agents with credentials, unrestricted shell access, private chat archives, or broad filesystem access unless essential and explicitly approved.
- Start with read-only review tasks. Grant write permissions only for a scoped project.
- Never let an agent publish, delete, overwrite, deploy, purchase, or change account/security settings without explicit user approval.
- Do not commit generated agent definitions copied from upstream wholesale into this public memory repository unless licensing, provenance, and maintenance are reviewed. Prefer referencing upstream and pinning a tested version/commit in a private project lock note if needed.
- The catalog and installer app do not automatically share this user's personal memory. Each AI tool must be given the relevant repository/files or an explicitly configured connector.

## Installation status

Documentation only. No desktop application or agent persona has been installed on the user's PC by this change. Local installation requires access to the Windows machine and user confirmation of selected targets.
