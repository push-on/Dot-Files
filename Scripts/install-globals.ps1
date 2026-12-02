# Global packages, PowerShell modules and agent skills. Run after install-winget.ps1 and install-scoop.ps1,
# in a new PowerShell window so node, bun, py and dotnet are on PATH.

# npm (global)
npm install -g @remotion/cli hyperframes agent-desktop adobe-premiere-pro-mcp @microsoft/inshellisense @juliusbrussee/caveman-code

# bun (global)
bun add -g vercel @opencode/cli

# Python 3.14 (Python Install Manager; don't also install the old "Python Launcher") + packages
py install 3.14
py -m pip install aggdraw cloudinary edge-tts faster-whisper gdown librosa matplotlib opencv-python-headless openpyxl pypdf PySocks rembg reportlab shapely

# uv-managed Pythons used by some projects
uv python install 3.12 3.11

# Rust toolchain
rustup default stable

# .NET tools
dotnet tool install -g wix --version 5.0.2

# PowerShell modules
Install-PSResource -Scope CurrentUser -TrustRepository CompletionPredictor, Microsoft.WinGet.Client, Microsoft.WinGet.CommandNotFound

# Agent skills (skills CLI, shared by Claude Code and Codex)
npx -y skills add heygen-com/hyperframes -g -y -s figma hyperframes hyperframes-cli hyperframes-registry media-use remotion-to-hyperframes reverse-any-video slideshow style-sampling
npx -y skills add remotion-dev/skills -g -y -s '*'
npx -y skills add vercel-labs/agent-desktop -g -y -s '*'
npx -y skills add NiazMorshed2007/reanimate -g -y -s '*'
npx -y skills add Leonxlnx/taste-skill -g -y -s design-taste-frontend

# Claude Code config, plugins and the rest of the skills live in the claude-setup repo:
#   gh repo clone push-on/claude-setup; .\claude-setup\setup.ps1

# GitHub sign-in for git
gh auth login; gh auth setup-git
