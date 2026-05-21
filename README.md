# Dotfiles

Personal backup/config vault for my development environment.

## Included

### VS Code
- settings.json
- keybindings.json
- snippets/

### Windows Terminal
- settings.json

### PowerShell
- Microsoft.PowerShell_profile.ps1

### Oh My Posh
- gruvbox.omp.json

### Neovim
- init.lua
- lua/

---

# Sync Process

The real config files stay in their original system locations.

This repository only stores copies.

To update the repo after changing configs locally:

```powershell
.\sync-dotfiles.ps1
```

Then:

```bash
git add .
git commit -m "update configs"
git push
```

---

# Important Notes

## Fonts
Install required Nerd Fonts before using the terminal theme.

Current font:
- JetBrainsMono Nerd Font

---

# Useful Commands

## VS Code extensions

```powershell
code --list-extensions
```

## PowerShell modules

```powershell
Get-InstalledModule
```

---

# Restore Checklist

1. Install:
   - PowerShell 7
   - Windows Terminal
   - Oh My Posh
   - Nerd Font

2. Copy configs from this repo

3. Reload PowerShell

4. Install VS Code extensions

Done.
