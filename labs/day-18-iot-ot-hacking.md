# Jour 18 : IoT and OT Hacking

**Durée** : 2h · **Niveau** : Intermédiaire · **Module CEH 18**

## Objectifs
- Appliquer le Module 18 (`18. IoT Hacking.pdf`) : surfaces d'attaque des objets connectés et des systèmes industriels (OT).
- Découvrir les objets IoT exposés sur **ton propre réseau** et évaluer leur configuration.
- Comprendre pourquoi les moteurs comme Shodan posent un risque pour l'IoT mal sécurisé, sans scanner de cibles tierces.

## Environnement
Ton propre réseau domestique ou le réseau du lab (jamais un réseau qui ne t'appartient pas).

## Étapes
1. **Inventaire IoT local** :
   ```bash
   nmap -sn 192.168.1.0/24          # adapte au sous-réseau de ta box
   nmap -sV -p 80,443,554,1883,8080,8883 192.168.1.0/24
   ```
   Identifie caméras, box, imprimantes, assistants connectés.
2. **Audit d'un objet que tu possèdes** : pour une caméra ou un routeur à toi, vérifie : mot de passe par défaut changé ? interface d'administration accessible depuis Internet ? firmware à jour ?
3. **Protocoles IoT courants** (lecture/observation) : MQTT (1883), CoAP (5683), UPnP (1900). Si tu as un service MQTT de test local :
   ```bash
   mosquitto_sub -h 127.0.0.1 -t '#' -v
   ```
   Observe si les messages circulent sans authentification.
4. **Exposition publique (lecture seule, sans scan actif)** : sur Shodan, recherche **ta propre IP publique** (`https://www.shodan.io/host/<ton_ip>`) pour voir ce qu'un attaquant verrait de l'extérieur de ton réseau.
5. **OT (notions)** : lis dans le cours la différence entre IT et OT (SCADA, PLC, Modbus) et pourquoi un correctif de sécurité y est bien plus difficile à déployer que sur un serveur classique.
6. **Durcissement** : change au moins un mot de passe par défaut d'un objet que tu possèdes, désactive l'accès distant inutile (UPnP, port forwarding).

## Questions
1. Pourquoi les objets IoT sont-ils souvent plus vulnérables qu'un serveur classique (mises à jour, mots de passe par défaut) ?
2. Qu'est-ce qui différencie fondamentalement la sécurité IT de la sécurité OT (contrainte de disponibilité, cycle de vie) ?
3. Quel est le risque d'un protocole comme MQTT sans authentification ni TLS ?

## Livrable (rapport)
- Inventaire des objets IoT détectés sur ton réseau (type, IP, port, service).
- Résultat de l'audit d'un objet que tu possèdes (mot de passe, firmware, exposition).
- Capture Shodan de ta propre exposition publique.
- Réponses aux 3 questions.
