# Root destination
$dotfiles = "C:\Users\nzoros\Desktop\NikosFiles\dotfiles"

# =========================
# WINDOWS TERMINAL
# =========================

Copy-Item `
  "C:\Users\nzoros\AppData\Local\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json" `
  "$dotfiles\windows-terminal\settings.json" `
  -Force

# =========================
# POWERSHELL PROFILE
# =========================

Copy-Item `
  "C:\Users\nzoros\Documents\PowerShell\Microsoft.PowerShell_profile.ps1" `
  "$dotfiles\windows-terminal\Microsoft.PowerShell_profile.ps1" `
  -Force

# =========================
# OH MY POSH THEME
# =========================

Copy-Item `
  "C:\Users\nzoros\AppData\Local\Programs\oh-my-posh\themes\gruvbox.omp.json" `
  "$dotfiles\windows-terminal\gruvbox.omp.json" `
  -Force

# =========================
# VSCODE SETTINGS
# =========================

$vscodeSource = "C:\Users\nzoros\AppData\Roaming\Code\User\profiles\-7ebc27a9"

Copy-Item `
  "$vscodeSource\settings.json" `
  "$dotfiles\vscode\settings.json" `
  -Force

Copy-Item `
  "$vscodeSource\keybindings.json" `
  "$dotfiles\vscode\keybindings.json" `
  -Force

# Copy snippets folder
Copy-Item `
  "$vscodeSource\snippets" `
  "$dotfiles\vscode\snippets" `
  -Recurse `
  -Force

Write-Host ""
Write-Host "Dotfiles synced successfully."
