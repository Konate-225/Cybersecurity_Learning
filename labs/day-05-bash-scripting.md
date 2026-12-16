# Jour 05 : Vulnerability Analysis

**Durée** : 2h30 · **Niveau** : Intermédiaire · **Module CEH 5**

## Objectifs
- Appliquer le Module 5 (`5.vulnerability Analysis.pdf`) : typologie des vulnérabilités, scoring CVSS.
- Lancer un scanner de vulnérabilités complet sur Metasploitable et interpréter ses résultats.
- Distinguer vrais et faux positifs, prioriser une remédiation.

## Environnement
Kali + **Greenbone/OpenVAS (GVM)** (ou Nessus Essentials) → Metasploitable 2 du lab uniquement (scanner bruyant).

## Étapes
1. **Installation** :
   ```bash
   sudo apt install gvm -y
   sudo gvm-setup          # long : note le mot de passe admin affiché
   sudo gvm-check-setup
   sudo gvm-start          # interface : https://127.0.0.1:9392
   ```
2. **Créer la cible et la tâche** : *Targets* → IP de Metasploitable ; *Tasks* → profil *Full and fast*. Lance et attends.
3. **Lire le rapport** : filtre `severity>7`. Pour 5 vulnérabilités, note : nom, CVSS, port, CVE, solution proposée.
4. **Vérification manuelle** : confirme 3 résultats à la main avec `nmap --script vuln -p<port> <IP>` ou `searchsploit <produit> <version>`. Classe : vrai positif / faux positif.
5. **Comparaison** : `nmap -sV --script vulners -p- <IP>` ; compare le volume et la pertinence des résultats avec GVM.
6. **Plan de remédiation** : classe les constats en 3 niveaux : immédiat / cette semaine / à planifier.

## Questions
1. Qu'est-ce que le score CVSS et quelles sont ses limites pour prioriser ?
2. Quelle différence entre un scan de vulnérabilités authentifié et non authentifié ?
3. Pourquoi ne jamais lancer un scan de vulnérabilités sans autorisation écrite ?

## Livrable (rapport)
- Export ou capture du rapport GVM (résumé exécutif).
- Tableau top 10 des vulnérabilités : nom / CVE / CVSS / service / remédiation.
- Analyse de 3 résultats vérifiés manuellement.
- Plan de remédiation priorisé.
- Réponses aux 3 questions.
