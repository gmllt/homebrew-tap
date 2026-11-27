# gmllt Homebrew Tap

Tap personnel pour [Mac Updater](https://github.com/gmllt/mac-update), application SwiftUI native avec CLI, Apple Silicon, macOS 14 minimum.

## Installation

Une release doit être **publiée**, pas en brouillon, pour que son archive soit accessible à Homebrew.

```sh
brew tap gmllt/tap
# Homebrew 7 : après examen du cask, autoriser son chargement
brew trust --cask gmllt/tap/mac-updater
brew install --cask gmllt/tap/mac-updater
open -a "Mac Updater"
mac-updater --help
```

Avec Homebrew récent, si la confiance du tap est demandée, examiner le cask puis suivre la procédure de confiance proposée par Homebrew. Elle est distincte de Gatekeeper.

Mise à jour et désinstallation :

```sh
brew update
brew upgrade --cask gmllt/tap/mac-updater
brew uninstall --cask gmllt/tap/mac-updater
```

Le cask ne supprime pas les réglages, l’historique ou les journaux utilisateur et n’installe aucun gestionnaire de paquets supplémentaire.

## Signature et Gatekeeper

Le bundle est signé **ad hoc**, sans certificat Apple Developer ID et sans notarisation. Cela permet de vérifier son intégrité, mais ne certifie pas un éditeur auprès d’Apple. Gatekeeper ou la politique du Mac peut empêcher l’ouverture. Ce tap ne désactive pas ces protections.

L’ancien argument `--no-quarantine` a été déprécié puis retiré de Homebrew ; il n’est pas compatible avec Homebrew 7.0.17 et n’est pas une solution d’installation documentée ici. Ne pas exécuter Homebrew avec sudo, ne pas désactiver Gatekeeper et ne pas contourner les politiques MDM. Si l’application n’est pas autorisée, utiliser la compilation locale depuis les sources ou le canal validé par l’organisation.

## Structure et maintenance

```text
homebrew-tap/
├── Casks/mac-updater.rb
├── .github/workflows/validate.yml
└── README.md
```

Le workflow de [gmllt/mac-update](https://github.com/gmllt/mac-update) met à jour uniquement `Casks/mac-updater.rb`, après publication de chaque version. La CI de ce tap vérifie la syntaxe Ruby, sans installation ni audit Gatekeeper. La signature ad hoc n’est pas présentée comme une validation Gatekeeper réussie.

Le cask initial référence le ZIP de `v1.0.0`, dont le SHA-256 a été vérifié. Cette release était encore en brouillon lors de la préparation : la publier avant de tenter l’installation. Le DMG reste disponible pour les versions qui en fournissent un ; le cask utilise le ZIP pour rester compatible avec la première release.

Références : [taps personnels](https://docs.brew.sh/How-to-Create-and-Maintain-a-Tap), [Cask Cookbook](https://docs.brew.sh/Cask-Cookbook), [retrait de --no-quarantine](https://github.com/Homebrew/brew/issues/23362).
