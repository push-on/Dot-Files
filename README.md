# Dot-Files

Fresh Windows setup: apps, dev tools, global packages and configs.

## 1. Apps (run in this order)

**winget** (admin PowerShell): GUI apps, SDKs, drivers, runtimes
```powershell
irm https://raw.githubusercontent.com/push-on/Dot-Files/main/Scripts/install-winget.ps1 | iex
```

**Scoop** (normal PowerShell): CLI tools and portable utilities
```powershell
irm https://raw.githubusercontent.com/push-on/Dot-Files/main/Scripts/install-scoop.ps1 | iex
```

**Global packages** (new PowerShell window): npm, bun, pip, uv, rustup, dotnet tools, PowerShell modules, agent skills
```powershell
irm https://raw.githubusercontent.com/push-on/Dot-Files/main/Scripts/install-globals.ps1 | iex
```

### Install by hand (not on winget or Scoop)
- DaVinci Resolve (blackmagicdesign.com), Microsoft 365 (office.com)
- AMD Chipset, Realtek audio/ethernet, NVIDIA driver (from the NVIDIA App), HuionTablet
- Codex desktop (Microsoft Store), Frame.io Transfer, ClickUp/Notion/Discord sign-in
- After Effects / Premiere / Photoshop / Media Encoder from Creative Cloud
- Plugins: aescripts + aeplugins, Autokroma, FilmConvert Nitrate, Mako, AutoSubs, Captioneer, SFX Drop
- OBS plugins: Advanced Scene Switcher, Move Transition, Background Removal (`royshil/obs-backgroundremoval`)

## 2. Configs

| File | Copy to |
|---|---|
| `Terminal Configs/ps-profile.ps1` | `$PROFILE` in PowerShell 7 (`Documents\PowerShell\Microsoft.PowerShell_profile.ps1`) |
| `Terminal Configs/windows-powershell-profile.ps1` | `$PROFILE` in Windows PowerShell 5 |
| `Terminal Configs/starship.toml` | `%USERPROFILE%\.config\starship.toml` |
| `Terminal Configs/.gitconfig` | `%USERPROFILE%\.gitconfig` |
| `Terminal Configs/win_term.json` | Windows Terminal → Settings → Open JSON file |
| `App Configs/vscodium-settings.json` | `%APPDATA%\VSCodium\User\settings.json` |
| `App Configs/vscodium-extensions.txt` | `Get-Content vscodium-extensions.txt \| % { codium --install-extension $_ }` |

Claude Code settings, plugins and the remaining skills: [push-on/claude-setup](https://github.com/push-on/claude-setup).

## 3. OBS

Before wiping, copy these to another drive:
- `%APPDATA%\obs-studio` (scenes, profiles, plugin settings)
- `C:\ProgramData\obs-studio\plugins` (fallback copy of the plugins)

After reinstalling: install OBS and its plugins, close OBS, copy `obs-studio` back to `%APPDATA%`, then re-pick the camera, display and Desktop Audio 2 devices.

## Tweaks

```powershell
powercfg.exe /hibernate off   # admin
code (Get-PSReadLineOption | select -ExpandProperty HistorySavePath)   # open shell history
```
