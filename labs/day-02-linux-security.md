# Jour 02 : Footprinting et Reconnaissance

**Durée** : 2h · **Niveau** : Débutant · **Module CEH 2**

## Objectifs
- Appliquer le Module 2 (`2.Footprinting and Reconnaissance.pdf`) : collecte passive d'informations.
- Refaire les 3 TP du dossier `Chapter 13 - Footprinting.txt` sur ta propre cible de lab.
- Distinguer footprinting passif et actif.

## Environnement
Kali → `certifiedhacker.com` (site officiel d'entraînement) et Metasploitable 2 de ton lab.

## Étapes
1. **Footprinting d'un serveur web par les ports** (`Chapter 13 - Footprinting.txt`, Practical 1) :
   ```bash
   sudo nmap -p80,81,443,8080,8180 -sS -sV certifiedhacker.com
   sudo nmap -p80,81,443,8080,8180 -sS -sV <IP_Metasploitable>
   ```
2. **Footprinting des technologies avec whatweb** (Practical 2) :
   ```bash
   whatweb -v http://<IP_Metasploitable>
   whatweb -v https://certifiedhacker.com
   ```
3. **Footprinting des répertoires avec dirb** (Practical 3) :
   ```bash
   dirb http://<IP_Metasploitable> > port80.txt
   dirb http://<IP_Metasploitable>:8180 > port8180.txt
   ```
4. **WHOIS et DNS** (complément) :
   ```bash
   whois certifiedhacker.com
   dig certifiedhacker.com ANY +noall +answer
   ```
5. **Moteurs passifs** : `crt.sh` pour les sous-domaines, Google dorks (`site:certifiedhacker.com filetype:pdf`), Wayback Machine (`web.archive.org`).
6. **Ta propre empreinte** : vérifie ton e-mail sur `haveibeenpwned.com` (note le résultat, jamais le mot de passe dans le rapport).

## Questions
1. Quelle différence entre footprinting passif et actif ? Lesquelles des étapes ci-dessus sont passives ?
2. Pourquoi `dirb` est-il considéré comme actif alors que WHOIS est passif ?
3. Que révèlent les bannières obtenues par `whatweb` à un attaquant ?

## Livrable (rapport)
- Sorties annotées des 3 TP (nmap, whatweb, dirb).
- Fiche WHOIS/DNS de la cible.
- Tableau passif vs actif pour chaque technique utilisée aujourd'hui.
- Réponses aux 3 questions.
