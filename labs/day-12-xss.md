# Jour 12 : Evading IDS, Firewalls and Honeypots

**Durée** : 2h · **Niveau** : Intermédiaire · **Module CEH 12**

## Objectifs
- Appliquer le Module 12 (`12. Evading IDS, Firewalls Honeypots.pdf`).
- Configurer un pare-feu `iptables` et observer comment un scan Nmap tente de le contourner.
- Comprendre les honeypots et les techniques de détection d'IDS (Suricata sera vu en détail au jour 24).

## Environnement
Kali → Ubuntu Server du lab (pare-feu).

## Étapes
1. **Pare-feu de base** (`iptables.txt`) :
   ```bash
   sudo iptables -A INPUT -i lo -j ACCEPT
   sudo iptables -A INPUT -p tcp --dport 22 -j DROP
   sudo iptables -A INPUT -p icmp --icmp-type echo-request -j DROP
   sudo iptables -L --line-numbers
   ```
2. Depuis Kali, `ping -c3 <IP_Ubuntu>` (doit échouer) puis `nmap -p22 <IP_Ubuntu>` (doit montrer `filtered`).
3. **Techniques d'évasion de scan** (observe dans Wireshark côté Ubuntu) :
   ```bash
   nmap -f <IP_Ubuntu>                 # fragmentation des paquets
   nmap -D RND:5 <IP_Ubuntu>           # leurres
   nmap --source-port 53 <IP_Ubuntu>   # port source de confiance
   nmap -T2 --scan-delay 2s <IP_Ubuntu>  # ralentissement
   ```
4. **Reconnaître un honeypot** : compare les bannières, les temps de réponse et la cohérence des services d'une vraie Metasploitable avec ce qu'un honeypot (ex. Cowrie, à lire en documentation) afficherait typiquement — liste 3 signes qui éveilleraient ta méfiance.
5. **Nettoyage** : `sudo iptables -F` sur l'Ubuntu.

## Questions
1. Pourquoi la fragmentation de paquets peut-elle contourner certains IDS basés sur des signatures simples ?
2. Quelle est la différence entre un pare-feu à états (stateful) et sans état (stateless) ?
3. Quel est l'intérêt d'un honeypot pour un défenseur, au-delà de la détection ?

## Livrable (rapport)
- Règles `iptables` utilisées avec capture de `iptables -L`.
- Comparaison des résultats de scan avant/après chaque technique d'évasion.
- 3 indices de détection d'un honeypot.
- Réponses aux 3 questions.
