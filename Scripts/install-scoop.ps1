# Scoop: CLI tools and portable utilities. Run in a normal (non-admin) PowerShell.
# irm https://raw.githubusercontent.com/push-on/Dot-Files/main/Scripts/install-scoop.ps1 | iex

Set-ExecutionPolicy RemoteSigned -Scope CurrentUser -Force
if (-not (Get-Command scoop -ErrorAction SilentlyContinue)) { Invoke-RestMethod get.scoop.sh | Invoke-Expression }

if (-not (Get-Command git -ErrorAction SilentlyContinue)) { scoop install git }   # buckets need git (winget script installs Git.Git)
scoop bucket add extras; scoop bucket add versions; scoop bucket add nerd-fonts

scoop install 7zip bun cmake ffmpeg jq ninja resvg starship uv extras/godot extras/everything extras/wiztree extras/bleachbit extras/bulk-crap-uninstaller extras/keyviz extras/inno-setup nerd-fonts/CascadiaCode-NF-Mono
