# Jour 09 : Social Engineering

**Durée** : 2h · **Niveau** : Intermédiaire · **Module CEH 9**

## Objectifs
- Appliquer le Module 9 (`9.Social Engineering.pdf`) : manipulation humaine, phishing, tabnabbing.
- Reproduire une page de phishing en environnement fermé avec SEToolkit (`Practical 1 - lan level.txt`) ou zphisher (`practical 3 - wan level.txt`).
- Comprendre la défense : sensibilisation, MFA, filtrage anti-phishing.

## Cadre strict
Ce TP se fait **exclusivement entre tes propres machines**, sans jamais envoyer de lien à une personne réelle en dehors de ce cadre pédagogique autorisé. Aucune collecte de vraies données.

## Étapes
1. **Phishing en réseau local avec SEToolkit** (`Practical 1 - lan level.txt`) :
   ```bash
   sudo setoolkit
   # 1) Social-Engineering Attacks
   # 2) Website Attack Vectors
   # 3) Credential Harvester Attack Method
   # 2) Site Cloner
   # IP pour la capture (ta propre IP de lab)
   # URL à cloner : une page de login de ton lab (ex. DVWA)
   ```
2. Depuis une 2e VM, ouvre la page clonée servie par Kali et saisis un identifiant **de test**. Observe la capture dans le terminal SEToolkit.
3. **Tabnabbing / ouverture de fenêtre piégée** (`csrf.txt`) : étudie le code fourni (ouverture d'une fenêtre masquée après un délai) et explique pourquoi la victime croit encore être sur le site d'origine.
4. **Variante clé-en-main (observation du code, sans cible réelle)** : lis le fonctionnement de `zphisher` (`practical 3 - wan level.txt`) — clonage de pages connues + tunnel pour exposition WAN. Explique pourquoi ce type d'outil est dangereux entre de mauvaises mains et pourquoi certains de ses usages sont illégaux hors cadre autorisé.
5. **Défense** : rédige une checklist anti-phishing (vérifier l'URL, le certificat, ne jamais saisir un mot de passe après un lien reçu par e-mail/SMS non sollicité, activer le MFA).

## Questions
1. Quelles sont les techniques de social engineering les plus courantes (hameçonnage, prétexting, appâtage, talonnage) ?
2. Pourquoi le MFA réduit-il fortement l'impact d'un vol d'identifiants par phishing ?
3. Quels indices techniques (URL, certificat, en-têtes) permettent à un utilisateur averti de repérer une page clonée ?

## Livrable (rapport)
- Capture de la page clonée et de l'identifiant « capturé » dans ton lab fermé.
- Explication du mécanisme de tabnabbing (`csrf.txt`) en tes propres mots.
- Checklist anti-phishing en 5 points, destinée à des utilisateurs non techniques.
- Réponses aux 3 questions.
