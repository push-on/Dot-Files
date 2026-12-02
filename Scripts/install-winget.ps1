# winget: GUI apps, SDKs, drivers and runtimes. Run in an admin PowerShell.
# irm https://raw.githubusercontent.com/push-on/Dot-Files/main/Scripts/install-winget.ps1 | iex

winget install -e --accept-package-agreements --accept-source-agreements `
  Microsoft.PowerShell Microsoft.WindowsTerminal Git.Git GitHub.cli VSCodium.VSCodium `
  OpenJS.NodeJS.LTS Python.PythonInstallManager Rustlang.Rustup Microsoft.DotNet.SDK.8 Microsoft.DotNet.DesktopRuntime.8 `
  Microsoft.VCRedist.2015+.x64 Microsoft.VCRedist.2015+.x86 Microsoft.WindowsSDK.10.0.26100 `
  Nvidia.CUDA Nvidia.Nsight.Compute Nvidia.PhysX XP8CLZL93F5Z4P `
  Anthropic.Claude OpenAI.ChatGPT Google.GeminiDesktop T3Tools.T3Code Anomaly.OpenCode.Desktop `
  Adobe.CreativeCloud Maxon.Cinema4D.2026 BlenderFoundation.Blender OBSProject.OBSStudio Canva.Affinity `
  CodecGuide.K-LiteCodecPack.Full Starpine.Screenbox OpenMedia.4KVideoDownloaderPlus Tonec.InternetDownloadManager qBittorrent.qBittorrent `
  Google.Chrome Google.GoogleDrive Spotify.Spotify XPDC2RH70K22MN 9NKSQGP7F2NH XPDBVSS44R0L9H XPFMMJNL4WBKMP `
  M2Team.NanaZip AdrienAllard.FileConverter CherubicSoftware.SageThumbs ThioJoe.SvgThumbnailExtension `
  xanderfrangos.twinkletray MicaForEveryone.MicaForEveryone

# Visual Studio Build Tools need the C++ workload, so they get their own command:
winget install -e Microsoft.VisualStudio.2022.BuildTools --override "--quiet --wait --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"
