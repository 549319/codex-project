# Windows / Codex deployment
Run from a trusted local Codex session with Windows PowerShell and Git for Windows. No administrator access is needed. Review the upstream scripts before executing them.

1. Clone this repository into a new directory; preserve existing work.
2. Read AGENTS.md and 00_Profile/PERSONAL_MEMORY.md (if present).
3. Run the installer below from the repository root. It clones the official Agency Agents source into a separate user-local directory, converts the full roster to Codex TOML, and copies only missing files. Existing configurations are preserved.
4. Restart Codex and test one specialist on a read-only task. Record actual results and any conflicts. Other platforms can use the official desktop app or their respective upstream installer.
5. For each new project, explicitly provide this repository's AGENTS.md and relevant memory as context. Do not assume global memory injection or parallel execution.

```powershell
powershell -NoProfile -File .\Install-Agency-Codex.ps1
```

Do not upload credentials, private files, or local configuration. Do not automatically push changes. 
