# Jour 23 : Projet final — mini pentest de synthèse

**Durée** : 3h · **Niveau** : Synthèse · **Projet final**

## Objectifs
- Mener un mini-test d'intrusion complet sur Metasploitable 2, en enchaînant les techniques des 20 modules CEH pratiqués.
- Produire un **rapport de pentest professionnel**, et non plus un rapport de lab journalier.
- Clôturer le programme : bilan de progression sur `PROGRESS.md`.

## Environnement
Kali → Metasploitable 2 (et, si disponible, l'Ubuntu/Windows de ton lab). Isolation réseau vérifiée (jour 1).

## Déroulé (reprends sans aide extérieure les techniques des jours précédents)
1. **Reconnaissance** (jours 2-3) : footprinting et scan complet, consigne tous les ports/services.
2. **Énumération** (jour 4) : détail des services (FTP, SSH, MySQL, SMB).
3. **Analyse de vulnérabilités** (jour 5) : scan GVM ou recherche manuelle de CVE par service.
4. **Exploitation** (jours 6, 13) : au moins 2 accès obtenus (ex. UnrealIRCd, Samba usermap_script, PHP-CGI, Tomcat).
5. **Post-exploitation** : sur un accès obtenu, énumère les utilisateurs locaux, les fichiers sensibles accessibles, les éventuels binaires SUID (sans aller plus loin que la preuve de concept).
6. **Mouvement applicatif** (jours 11, 14, 15) : au moins une faille web exploitée sur DVWA (SQLi, CSRF, upload ou LFI).
7. **Nettoyage** : documente ce qu'il faudrait faire pour « couvrir ses traces » en test légitime (suppression des fichiers déposés, fermeture des sessions) — à des fins de compréhension, sans réellement effacer les preuves destinées au rapport.

## Rapport final (différent du template quotidien)
Rédige un rapport de pentest structuré en :
1. **Résumé exécutif** (non technique, 10 lignes, pour un lecteur « management »).
2. **Périmètre et méthodologie** (NIST/PTES/CEH, cibles, dates, limites).
3. **Constats détaillés**, classés par gravité (Critique/Élevée/Moyenne/Faible), chacun avec : description, preuve, CVE si applicable, recommandation.
4. **Chaîne d'attaque** (kill chain réalisée) sous forme de schéma.
5. **Plan de remédiation priorisé**.
6. **Annexes** : commandes brutes, captures.

## Livrable
- Le rapport de pentest complet (`reports/day-23_final-pentest.md`), au format décrit ci-dessus plutôt que le `REPORT_TEMPLATE.md` habituel.
- `PROGRESS.md` entièrement coché, avec le journal de bord rempli pour les 23 jours.
- Une rétrospective personnelle en 10 lignes : ce que tu maîtrises, ce qu'il reste à approfondir (ex. SIEM/Wazuh, Suricata, forensic — à poursuivre en autoformation au-delà de ce programme).
