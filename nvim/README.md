# Ma config nvim

## Linux

Charger la config de ce repo
```bash
#Pour connecter github
sudo apt update
sudo apt install -y git gh
gh auth login

#Pour cloner le repo dans le dossier de config
git clone https://github.com/Felix-Rhay/nvim-config.git ~/.config/nvim/

#Lancer le script de setup de la config
chmod +x ~/.config/nvim/init.sh
~/.config/nvim/init.sh
```

---
## Windows

Installer le terminal
```powershell
winget install --id Microsoft.PowerShell --source winget
```

Installer Chocolatey
```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
```

Installer neovim
```powershell
choco install neovim
```

Charger la config de ce repo
```powershell
#Pour connecter github
choco install gh
gh auth login

#Pour cloner le repo dans le dossier de config
cd $env:LOCALAPPDATA
Remove-Item -P "remove-item -Path ".\nvim\" -Recurse
git clone https://github.com/Felix-Rhay/nvim-config.git
Rename-Item -Path "$env:LOCALAPPDATA\nvim-config" -NewName "nvim"
```

> Font pour les icones neotree: CaskaydiaCove Nerd Font
