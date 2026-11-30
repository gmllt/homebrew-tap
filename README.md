# Homebrew Tap — Upmantle

Installez [Upmantle](https://github.com/gmllt/upmantle), l’application native macOS pour vérifier les mises à jour de vos logiciels et nettoyer leurs caches.

Mac Apple Silicon, macOS 14 ou version ultérieure et Homebrew requis.

## Installation

```sh
brew tap gmllt/tap
brew trust --tap gmllt/tap
brew install --cask gmllt/tap/upmantle
```

Le cask `upmantle` installe **Upmantle** et sa commande Terminal.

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

Si vous aviez installé `mac-updater`, Homebrew dispose du renommage. Pour le déclencher explicitement :

```sh
brew update
brew migrate --cask gmllt/tap/mac-updater
```

## Mise à jour

```sh
brew update
brew upgrade --cask gmllt/tap/upmantle
```

## Désinstallation

```sh
brew uninstall --cask gmllt/tap/upmantle
```

Les paramètres, l’historique et les journaux sont conservés.

[Guide d’utilisation](https://github.com/gmllt/upmantle#readme) · [Signaler un problème](https://github.com/gmllt/upmantle/issues)
