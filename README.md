# SamaSuccess – Phase 1

Tâches, objectifs avec progression, minuteur de concentration. Données locales.

## 1. Installer (Ubuntu)

    sudo apt update && sudo apt install -y git curl unzip xz-utils zip libglu1-mesa
    git clone -b stable https://github.com/flutter/flutter.git ~/flutter
    echo 'export PATH="$HOME/flutter/bin:$PATH"' >> ~/.bashrc && source ~/.bashrc

Installe ensuite Android Studio (https://developer.android.com/studio), ouvre-le
une fois pour télécharger le SDK, ajoute « Android SDK Command-line Tools »
dans le SDK Manager, puis :

    flutter doctor --android-licenses
    flutter doctor

## 2. Lancer (dans ce dossier)

    flutter create --platforms=android,ios --org sn.samasuccess .
    flutter pub get
    flutter test
    flutter run

Sur un téléphone Android : active les options développeur et le débogage USB.
Sans téléphone : crée un émulateur dans Android Studio (Device Manager).

## Limites de cette phase

- Pas encore de compte, d'IA, de blocage ni de paiement.
- Pas de notification : la fin de session s'affiche dans l'application.
