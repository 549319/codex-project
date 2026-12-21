# Windows Local Setup

## Phase 1 — prerequisites
1. Install Git for Windows from its official source.
2. Install Obsidian from its official source.
3. Choose a stable local folder, for example `%USERPROFILE%\\Documents\\Personal-AI-OS`.
4. Confirm the GitHub repository is private before cloning.

## Phase 2 — clone
Open PowerShell and run:

```powershell
cd $HOME\Documents
git clone https://github.com/549319/codex-project.git Personal-AI-OS
```

Sign in through Git Credential Manager when prompted. Do not paste a personal access token into chat or save it in a Markdown file.

## Phase 3 — open as a vault
1. Open Obsidian.
2. Choose **Open folder as vault**.
3. Select the cloned `Personal-AI-OS` folder.
4. Pin the vault and confirm Markdown files open correctly.

## Phase 4 — first sync
```powershell
cd $HOME\Documents\Personal-AI-OS
git status
git pull --ff-only
```

After reviewing local changes:
```powershell
git add .
git commit -m "Update personal knowledge"
git push
```

Do not enable unattended auto-commit until the privacy and review workflow has been tested.
