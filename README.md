# Homebrew Tap — Mac Updater

Installez [Mac Updater](https://github.com/gmllt/mac-update), une application macOS pour centraliser les mises à jour de vos logiciels et le nettoyage de vos caches.

**Prérequis :** Mac Apple Silicon, macOS 14 ou version ultérieure et Homebrew.

## Installation

```sh
brew tap gmllt/tap
brew install --cask gmllt/tap/mac-updater
```

Si Homebrew demande d’autoriser le cask après consultation de son contenu :

```sh
brew trust --cask gmllt/tap/mac-updater
brew install --cask gmllt/tap/mac-updater
```

Le cask installe l’application et sa commande Terminal.

## Utilisation

Ouvrir l’application :

```sh
open -a "Mac Updater"
```

Prévisualiser les opérations depuis le Terminal :

```sh
mac-updater --dry-run
```

Mettre à jour tous les éléments autorisés sans confirmation interactive :

```sh
mac-updater --all --yes
```

Consultez le [guide d’utilisation](https://github.com/gmllt/mac-update#readme) pour la sélection des mises à jour, le nettoyage et les paramètres.

## Mise à jour

```sh
brew update
brew upgrade --cask gmllt/tap/mac-updater
```

## Désinstallation

```sh
brew uninstall --cask gmllt/tap/mac-updater
```

Vos paramètres, votre historique et vos journaux sont conservés.

## Assistance

Signalez les problèmes dans les [issues de Mac Updater](https://github.com/gmllt/mac-update/issues).
