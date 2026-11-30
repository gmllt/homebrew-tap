# Homebrew Tap — Upmantle

Installez [Upmantle](https://github.com/gmllt/upmantle), l’application native macOS pour vérifier les mises à jour de vos logiciels et nettoyer leurs caches.

Mac Apple Silicon, macOS 14 ou version ultérieure et Homebrew requis.

## Installation

```sh
brew tap gmllt/tap
brew trust --tap gmllt/tap
brew install --cask gmllt/tap/mac-updater
```

Le cask garde le nom `mac-updater` ; il installe **Upmantle** et la commande `upmantle`.

Ouvrir l’application :

```sh
open -a Upmantle
```

Si macOS bloque l’ouverture, après téléchargement depuis ce projet :

```sh
xattr -dr com.apple.quarantine "/Applications/Upmantle.app"
open "/Applications/Upmantle.app"
```

## Depuis le Terminal

```sh
upmantle --dry-run
upmantle --all --yes
```

## Mise à jour

```sh
brew update
brew upgrade --cask gmllt/tap/mac-updater
```

## Désinstallation

```sh
brew uninstall --cask gmllt/tap/mac-updater
```

Les paramètres, l’historique et les journaux sont conservés.

[Guide d’utilisation](https://github.com/gmllt/upmantle#readme) · [Signaler un problème](https://github.com/gmllt/upmantle/issues)
