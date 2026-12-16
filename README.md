# Cybersecurity_Learning

Programme de **23 labs quotidiens**, construit sur le matériel de cours **CEH v12** présent dans ce dépôt (modules 1 à 20) + 3 jours de révision/projet final.
Chaque jour = **1 lab (2h à 3h)** + **1 rapport** à rédiger.

## Règle d'or (légalité et éthique)

> Tous les labs se font **uniquement** sur tes propres machines virtuelles, sur des plateformes d'entraînement autorisées
> (TryHackMe, Hack The Box, OverTheWire, PortSwigger Academy, VulnHub) ou sur des cibles explicitement prévues pour l'entraînement
> (`certifiedhacker.com`, `testphp.vulnweb.com`, `altoromutual.com`, Metasploitable, DVWA).
> Ne scanne ni n'attaque jamais un système qui ne t'appartient pas et pour lequel tu n'as pas d'autorisation écrite.
> Le réseau du lab doit être isolé (Host-Only / NAT interne).
>
> Des fichiers de TP présents dans ce dépôt (`manual sql injection tutorial.txt`, `sqlmap tutorial.txt`, `Practical 2 - wan level.txt`) référençaient à l'origine
> de vrais sites tiers (`burobd.org`, `jspmicoer.edu.in`, `ruce.ac.in`) sans autorisation. Les labs de ce programme reprennent les mêmes techniques
> mais **uniquement** sur des cibles légales listées ci-dessus.

## Comment utiliser ce dépôt

1. Ouvre le lab du jour dans `labs/` (ex. `labs/day-01-lab-setup.md`).
2. Crée le rapport du jour : `./scripts/new-report.sh 1` (crée `reports/day-01_AAAA-MM-JJ.md` à partir du modèle).
3. Fais le lab en prenant des **notes et captures d'écran** au fur et à mesure (dossier `reports/img/`).
4. Remplis le rapport avec les sections demandées dans la partie « Livrable » du lab.
5. Coche le jour dans [`PROGRESS.md`](PROGRESS.md), puis `git add . && git commit -m "Day XX" && git push`.

## Programme (aligné sur les modules CEH v12 du dépôt)

| Bloc | Modules CEH | Jours |
|---|---|---|
| Fondations et reconnaissance | 1-5 : Intro, Footprinting, Scanning, Enumeration, Vulnerability Analysis | 1 – 5 |
| Exploitation et attaques réseau | 6-10 : System Hacking, Malware, Sniffing, Social Engineering, DoS | 6 – 10 |
| Attaques avancées et web | 11-15 : Session Hijacking, Evasion IDS/FW, Hacking Webservers/Web Apps, SQL Injection | 11 – 15 |
| WiFi, mobile, IoT, cloud, crypto | 16-20 : Wireless, Mobile, IoT/OT, Cloud, Cryptographie | 16 – 20 |
| Révision et projet final | Entretiens, blueprint d'examen CEH, mini-pentest de synthèse | 21 – 23 |

### Index des labs

| Jour | Lab | Module CEH / source |
|---|---|---|
| 01 | [Introduction à l'Ethical Hacking](labs/day-01-lab-setup.md) | Module 1 |
| 02 | [Footprinting et Reconnaissance](labs/day-02-linux-security.md) | Module 2 |
| 03 | [Scanning Networks](labs/day-03-wireshark.md) | Module 3 |
| 04 | [Enumeration](labs/day-04-nmap.md) | Module 4 |
| 05 | [Vulnerability Analysis](labs/day-05-bash-scripting.md) | Module 5 |
| 06 | [System Hacking](labs/day-06-osint.md) | Module 6 |
| 07 | [Malware Threats](labs/day-07-service-enumeration.md) | Module 7 |
| 08 | [Sniffing](labs/day-08-web-recon.md) | Module 8 |
| 09 | [Social Engineering](labs/day-09-smb-ftp-ssh.md) | Module 9 |
| 10 | [Denial-of-Service](labs/day-10-vulnerability-scan.md) | Module 10 |
| 11 | [Session Hijacking](labs/day-11-sql-injection.md) | Module 11 |
| 12 | [Evading IDS, Firewalls, Honeypots](labs/day-12-xss.md) | Module 12 |
| 13 | [Hacking Web Servers](labs/day-13-csrf-upload.md) | Module 13 |
| 14 | [Hacking Web Applications](labs/day-14-cmdi-lfi.md) | Module 14 |
| 15 | [SQL Injection](labs/day-15-burp-juiceshop.md) | Module 15 |
| 16 | [Hacking Wireless Networks](labs/day-16-wireless-hacking.md) | Module 16 |
| 17 | [Hacking Mobile Platforms](labs/day-17-mobile-hacking.md) | Module 17 |
| 18 | [IoT and OT Hacking](labs/day-18-iot-ot-hacking.md) | Module 18 |
| 19 | [Cloud Computing](labs/day-19-cloud-computing.md) | Module 19 |
| 20 | [Cryptography](labs/day-20-cryptography.md) | Module 20 |
| 21 | [Révision : entretiens et profils métier](labs/day-21-interview-prep.md) | HR / SOC Analyst / Splunk / Red Team |
| 22 | [Révision : blueprint d'examen CEH](labs/day-22-ceh-exam-blueprint.md) | CEH Exam Blueprint |
| 23 | [Projet final : mini pentest de synthèse](labs/day-23-final-project.md) | Synthèse modules 1-20 |

> Les noms de fichiers (`day-01-lab-setup.md`, `day-05-bash-scripting.md`, etc.) datent d'une première version générique du programme
> et ne correspondent plus au titre réel du jour : fie-toi au tableau ci-dessus, pas au nom de fichier.

## Structure du dépôt

```
labs/        les 23 labs quotidiens
templates/   modèle de rapport journalier
reports/     tes rapports (un par jour) + img/ pour les captures
scripts/     outils (génération de rapport)
PROGRESS.md  suivi de progression
*.pdf/.pptx  cours CEH v12 (modules 1-20) servant de référence à chaque lab
*.txt        notes de TP et transcriptions de sessions, réutilisées dans les labs
```

## Outils principaux

Kali Linux, VirtualBox/VMware, Wireshark, Nmap, Burp Suite Community, Metasploit, John the Ripper/Hashcat, Hydra/Medusa,
Aircrack-ng, OpenVAS/GVM, OpenSSL, apktool, plus les cibles DVWA, Metasploitable 2, `certifiedhacker.com`, `testphp.vulnweb.com`, `altoromutual.com`.
