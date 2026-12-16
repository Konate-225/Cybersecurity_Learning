# Jour 17 : Hacking Mobile Platforms

**Durée** : 2h · **Niveau** : Intermédiaire · **Module CEH 17**

## Objectifs
- Appliquer le Module 17 (`17. Hacking Mobile Platforms.pdf`) : surfaces d'attaque Android/iOS, permissions abusives.
- Comprendre, sur **ton propre téléphone**, les risques décrits dans les TP du dossier (`Chapter 17 Mobile Hacking - 1st Practical.txt` : géolocalisation avec Hound ; `2nd Practical.txt` : géolocalisation avec MapEye ; `3rd Practical.txt` : accès caméra avec CamPhish).
- Analyser un APK légitime pour comprendre ses permissions, sans jamais installer d'outil de ce type sur l'appareil d'autrui.

## Cadre strict
Les trois outils cités (Hound, MapEye, CamPhish) fonctionnent en trompant une victime pour qu'elle ouvre un lien ou installe une app malveillante. **Ils ne doivent jamais être utilisés contre un vrai téléphone qui n'est pas le tien, avec ou sans consentement verbal.** Aujourd'hui, le TP se limite à : (a) lire le code de ces outils pour comprendre le mécanisme, (b) tester sur ton propre téléphone en pleine conscience, (c) analyser un APK légitime.

## Étapes
1. **Comprendre le mécanisme** : clone et lis le code (sans l'exécuter contre un tiers) :
   ```bash
   git clone https://github.com/techchipnet/hound.git
   git clone https://github.com/bhikandeshmukh/MapEye.git
   git clone https://github.com/techchipnet/CamPhish.git
   ```
   Pour chacun, identifie : quelle permission ou quelle API web est exploitée (géolocalisation HTML5, caméra via navigateur), et comment le lien est présenté à la victime.
2. **Test sur ton propre appareil, en conscience** : exécute un seul des trois (`hound.sh` par exemple) et ouvre le lien généré depuis ton propre téléphone, pour voir exactement quelle autorisation le navigateur demande (localisation, caméra). Refuse si tu veux simplement observer la demande de permission.
3. **Analyse de permissions Android** : prends un APK que tu as légalement (un de tes projets, ou un APK libre) :
   ```bash
   apktool d app.apk -o app_decoded
   cat app_decoded/AndroidManifest.xml | grep -i uses-permission
   ```
   Liste les permissions demandées et juge si chacune est justifiée par la fonction de l'app.
4. **Bonnes pratiques mobiles** : vérifie sur ton propre téléphone : verrouillage biométrique, chiffrement du stockage, source des apps (store officiel uniquement), mises à jour de sécurité à jour.

## Questions
1. Pourquoi un lien de géolocalisation HTML5 n'a-t-il pas besoin d'installer d'application pour fonctionner ?
2. Quelle différence entre une permission Android « normale » et une permission « dangereuse » ?
3. Pourquoi le sideloading d'APK (hors store officiel) augmente-t-il le risque de ce type d'attaque ?

## Livrable (rapport)
- Explication du mécanisme de chacun des 3 outils (sans capture d'une vraie victime).
- Capture de la demande de permission observée sur ton propre téléphone.
- Liste des permissions de l'APK analysé, avec jugement justifié/excessif pour chacune.
- Réponses aux 3 questions.
