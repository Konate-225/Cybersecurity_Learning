# Jour 01 : Introduction à l'Ethical Hacking

**Durée** : 2h · **Niveau** : Débutant · **Module CEH 1**

## Objectifs
- Relier le vocabulaire du Module 1 (`1.Intro to Ethical Hacking.pdf`) à une pratique concrète.
- Construire le lab isolé qui servira pour tous les jours suivants.
- Comprendre le cadre légal : types de hackers, phases d'une attaque, lois applicables.

## Avant de commencer : lis le cours
Ouvre `1.Intro to Ethical Hacking.pdf` et note les définitions de : hacker éthique / black hat / grey hat, les 5 phases d'une attaque (Reconnaissance, Scanning, Gaining Access, Maintaining Access, Covering Tracks), et les notions de CIA triad (Confidentialité, Intégrité, Disponibilité).

## Règle d'or du lab (à respecter tous les jours)
> Tous les labs se font sur tes propres VM ou sur des cibles officiellement prévues pour l'entraînement : Metasploitable 2, DVWA, OverTheWire, `certifiedhacker.com` (site d'entraînement officiel fourni par EC-Council), `testphp.vulnweb.com` (cible légale d'OWASP/Acunetix), ou `altoromutual.com` (démo IBM intentionnellement vulnérable). Jamais de scan ni d'attaque sur un site que tu ne possèdes pas et qui n'est pas explicitement prévu pour ça.

## Prérequis
VirtualBox ou VMware, 16 Go de RAM recommandés (8 Go minimum), 60 Go de disque libre.

## Machines à installer
| VM | Rôle | Source |
|---|---|---|
| Kali Linux | Machine attaquante | kali.org (image VM prête à l'emploi) |
| Metasploitable 2 | Cible vulnérable | sourceforge.net/projects/metasploitable |
| Windows 10/11 Evaluation (option) | Cible Windows | microsoft.com/evalcenter |

## Étapes
1. Installe VirtualBox, importe Kali et Metasploitable 2.
2. Crée un **réseau Host-Only** (`vboxnet0`, ex. `192.168.56.0/24`).
3. Configure chaque VM sur ce réseau ; ajoute une 2e carte NAT sur Kali si tu veux Internet (pour `certifiedhacker.com`).
4. Relève les IP : `ip a` (Kali) / `ifconfig` (Metasploitable, login `msfadmin`/`msfadmin`).
5. Teste la connectivité : `ping -c 3 <IP_Metasploitable>`.
6. Vérifie l'isolation : depuis Metasploitable, `ping 8.8.8.8` doit échouer si elle n'a pas de carte NAT.
7. Mets à jour Kali : `sudo apt update && sudo apt full-upgrade -y`.
8. Prends un **snapshot** de chaque VM nommé `J01-clean`.
9. Vérifie l'accès au site d'entraînement officiel : `ping -c 3 certifiedhacker.com` depuis Kali.

## Questions
1. Quelles sont les 5 phases d'une attaque selon le CEH, et à quel(s) jour(s) de ce programme correspond chacune ?
2. Quelle différence entre un pentest autorisé et du piratage, légalement parlant ?
3. Pourquoi Metasploitable ne doit-elle jamais être exposée à Internet ?

## Livrable (rapport)
- Schéma du réseau avec IP et rôle de chaque VM.
- Captures : `ip a` de Kali, ping réussi vers la cible, test d'isolation.
- Résumé en 5 lignes des 5 phases d'une attaque (Module 1).
- Réponses aux 3 questions.
