# Jour 03 : Scanning Networks

**Durée** : 2h30 · **Niveau** : Débutant · **Module CEH 3**

## Objectifs
- Appliquer le Module 3 (`3.Scanning Networks.pdf`) : découverte d'hôtes, de ports, bannières.
- Comparer les types de scan Nmap et leur visibilité dans Wireshark.
- Utiliser les scripts NSE d'énumération de services (base du jour 4).

## Environnement
Kali (Nmap + Wireshark) → Metasploitable 2 du lab.

## Étapes
1. **Découverte d'hôtes** : `nmap -sn 192.168.56.0/24`
2. **Scan TCP rapide puis complet** : `nmap -F <IP>` puis `nmap -p- -T4 <IP>`
3. **Versions et OS** : `nmap -sV <IP>` puis `sudo nmap -O <IP>`
4. **Types de scan, observés en parallèle dans Wireshark** :
   ```bash
   sudo nmap -sS <IP>   # SYN (half-open)
   nmap -sT <IP>        # connect()
   sudo nmap -sU --top-ports 20 <IP>   # UDP
   ```
   Filtre Wireshark `tcp.flags.syn==1` : identifie SYN, SYN-ACK, ACK (ou RST pour un port fermé).
5. **Scan complet et export** : `sudo nmap -A -T4 <IP> -oA scans/meta-full`
6. **Scripts NSE par défaut** : `nmap --script=default,vuln -p 21,22,80,445 <IP>`
7. **Discrétion** : `-T2`, `--scan-delay 1s` ; compare le temps et le volume de paquets avec un scan `-T4`.
8. **Formats de sortie** : `-oN`, `-oX`, `-oG`. Convertis le XML en HTML : `xsltproc scan.xml -o scan.html`.

## Questions
1. Quelle différence entre `-sS` et `-sT` ? Lequel laisse le moins de traces côté cible ?
2. Que signifient les états *open*, *closed*, *filtered* ?
3. Pourquoi un scan UDP est-il plus lent et moins fiable qu'un scan TCP ?

## Livrable (rapport)
- Tableau des ports : port / service / version / risque.
- Capture Wireshark du handshake TCP annotée (SYN scan vs connect scan).
- Sortie `-A` annotée (3 constats importants).
- Réponses aux 3 questions.
