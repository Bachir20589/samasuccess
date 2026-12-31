# Tester sans Flutter ni émulateur

1. Sur github.com, crée un dépôt **public** nommé `samasuccess`, vide.
   (GitHub Pages gratuit demande un dépôt public : n'y mets aucune clé secrète.)
2. Dans ce dossier :

       git init -b main
       git add .
       git commit -m "Phase 1"
       git remote add origin https://github.com/TON_PSEUDO/samasuccess.git
       git push -u origin main

   Au mot de passe, colle un jeton d'accès GitHub (Settings > Developer settings >
   Personal access tokens), avec les droits « repo » et « workflow ».
3. Dans le dépôt : Settings > Pages > Source : **GitHub Actions**.
4. Onglet Actions > build > **Run workflow**.
5. Quand tout est vert :
   - iPhone : ouvre https://TON_PSEUDO.github.io/samasuccess/ dans Safari.
   - Android : télécharge `samasuccess-apk` en bas de la page du build, dézippe
     et installe l'APK.

La version web sert seulement à essayer l'interface : elle ne pourra pas
bloquer d'applications.
