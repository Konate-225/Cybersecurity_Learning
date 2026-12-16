# Jour 08 : Sniffing

**Durée** : 2h · **Niveau** : Intermédiaire · **Module CEH 8**

## Objectifs
- Appliquer le Module 8 (`8. Sniffing.pdf`) : sniffing passif vs actif, ARP poisoning.
- Reproduire une attaque MITM par empoisonnement ARP et intercepter un mot de passe HTTP en clair (`Practical 1 - mitm.txt`, `sessionhijackingwithmitm.txt`).
- Comprendre pourquoi HTTPS neutralise cette attaque.

## Environnement
Kali (attaquant) + une 2e VM du lab (victime) sur le même réseau Host-Only. Cible applicative : `altoromutual.com` (démo IBM volontairement vulnérable, prévue pour cet usage) ou une copie locale.

## Étapes
1. **Activer le relais IP** (terminal 1) :
   ```bash
   sudo su
   echo 1 > /proc/sys/net/ipv4/ip_forward
   route -n
   ```
2. **Empoisonnement ARP dans les deux sens** (`Practical 1 - mitm.txt`) :
   ```bash
   # terminal 2
   arpspoof -t <IP_routeur_ou_passerelle_lab> <IP_victime>
   # terminal 3
   arpspoof -t <IP_victime> <IP_routeur_ou_passerelle_lab>
   ```
3. Depuis la VM victime, ouvre `http://altoromutual.com` et connecte-toi sur la page de login (compte de test `jsmith` / `demo1234`, prévu pour l'entraînement).
4. **Capture** : ouvre Wireshark sur Kali, interface `eth0`, filtre `http.request.method==POST` puis, après capture, clic droit → *Follow* → *HTTP Stream* pour voir les identifiants en clair. Filtre alternatif pour les cookies de session : `http.cookie`.
5. **Comparaison avec le chiffré** : refais le test en visitant un site en HTTPS depuis la victime et constate que Wireshark ne montre plus rien de lisible.
6. **Nettoyage** : arrête les deux `arpspoof` (`Ctrl+C`) et vérifie que les tables ARP reviennent à la normale (`arp -a`).

## Questions
1. Pourquoi l'empoisonnement ARP fonctionne-t-il uniquement sur le même segment réseau (LAN) ?
2. Qu'est-ce qui, dans HTTPS, empêche la lecture du mot de passe en clair même en position MITM ?
3. Quelles protections (switch, 802.1X, ARP inspection) limitent ce type d'attaque en entreprise ?

## Livrable (rapport)
- Schéma de l'attaque (attaquant, victime, passerelle, flux).
- Captures : empoisonnement ARP actif (`arp -a` côté victime), identifiants interceptés en clair.
- Comparaison HTTP vs HTTPS pour la même manipulation.
- 3 contre-mesures concrètes.
- Réponses aux 3 questions.
