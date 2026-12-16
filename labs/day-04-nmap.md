# Jour 04 : Enumeration

**Durée** : 2h30 · **Niveau** : Intermédiaire · **Module CEH 4**

## Objectifs
- Appliquer le Module 4 (`4.Enumeration.pdf`) et le TP `July 19th 2024 Chapter 4 Notes.txt`.
- Énumérer FTP, SSH et MySQL avec les scripts NSE dédiés.
- Préparer la liste des comptes/services qui serviront au cassage de mots de passe (jour 6).

## Environnement
Kali → Metasploitable 2 et `certifiedhacker.com` (site officiel d'entraînement).

## Étapes
1. **Énumération FTP (port 21)** :
   ```bash
   sudo nmap certifiedhacker.com -T4
   locate *.nse | grep ftp
   sudo nmap -p21 --script ftp-anon.nse,ftp-syst.nse certifiedhacker.com
   sudo nmap -p21 --script ftp-anon.nse,ftp-syst.nse <IP_Metasploitable>
   ```
2. **Énumération SSH (port 22)** :
   ```bash
   locate *.nse | grep ssh
   sudo nmap -p22 --script ssh-*.nse,ssh2-enum-algos.nse,sshv1.nse -T4 certifiedhacker.com
   ```
3. **Énumération MySQL (port 3306)** :
   ```bash
   locate *.nse | grep -i mysql
   sudo nmap -p3306 --script mysql-variables.nse,mysql-users.nse,mysql-query.nse,mysql-info.nse,mysql-enum.nse,mysql-empty-password.nse,mysql-dump-hashes.nse,mysql-databases.nse <IP_Metasploitable> -T4 -oN mysqlenum.txt
   ```
4. **Énumération générale** : `sudo nmap -sS -sC <IP_Metasploitable>`
5. **SMB (complément)** :
   ```bash
   enum4linux -a <IP_Metasploitable> | tee enum4linux.txt
   smbclient -L //<IP_Metasploitable>/ -N
   ```
6. **Fiche de synthèse** : pour chaque service (FTP, SSH, MySQL, SMB), note les comptes, versions et options d'authentification découverts — tu les réutiliseras au jour 6 (cassage de mots de passe).

## Questions
1. Pourquoi l'énumération va-t-elle plus loin que le simple scan de ports du jour 3 ?
2. Qu'est-ce qu'une « session nulle » SMB et pourquoi est-elle dangereuse ?
3. Quels comptes/service te semblent les plus exploitables pour la suite du programme ?

## Livrable (rapport)
- Tableau d'inventaire : service / port / version / information sensible obtenue.
- Sorties annotées des 3 TP NSE (FTP, SSH, MySQL).
- Résultat `enum4linux` : partages et comptes trouvés.
- Réponses aux 3 questions.
