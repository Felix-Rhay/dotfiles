# Cloner les Dotfiles linux
```bash
# Recommandé, mais fonctionne ailleurs que ~/dotfiles/
git clone https://github.com/Felix-Rhay/dotfiles.git ~/dotfiles/
```

# Utilisation
## Installer les dotfiles et dépendances
```bash
./install.sh
```

## Désinstaller les dépendances
```bash
./uninstall.sh
```

## Modifier les dépendances
Il faut modifier les packages dans packages/xxx.txt où xxx est le package manager à utiliser.

**`apt.txt`** 
```
git
curl
etc
...
```
