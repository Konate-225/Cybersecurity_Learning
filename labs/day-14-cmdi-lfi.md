# Jour 14 : Hacking Web Applications

**Durée** : 2h · **Niveau** : Intermédiaire · **Module CEH 14**

## Objectifs
- Appliquer le Module 14 (`14. Hacking Web Applications.pdf`) : OWASP Top 10, logique applicative.
- Exploiter une CSRF (`csrf.txt`) et un upload de fichier non contrôlé sur DVWA.
- Comprendre l'injection de commandes et la traversée de fichiers (LFI), préalables à l'injection SQL du jour 15.

## Environnement
Kali + DVWA (Metasploitable `http://<IP>/dvwa` ou Ubuntu). Connexion `admin` / `password`, *DVWA Security* → **Low**.

## Partie A : CSRF
1. Ouvre *CSRF* : change le mot de passe, observe l'URL sans jeton.
2. Étudie `csrf.txt` : une page piégée ouvre une iframe/fenêtre cachée vers une action sensible après un délai (tabnabbing + CSRF combinés). Reproduis une version simplifiée pointant vers ton DVWA :
   ```html
   <img src="http://<IP_DVWA>/dvwa/vulnerabilities/csrf/?password_new=hacked&password_conf=hacked&Change=Change" width="0" height="0">
   ```
3. Remets le mot de passe à `password` ensuite.

## Partie B : upload de fichiers
4. *File Upload* : envoie une image légitime, puis un fichier `poc.php` contenant uniquement `<?php phpinfo(); ?>`. Si le serveur l'exécute, c'est la condition d'une exécution de code à distance. Ne dépose rien de plus dangereux.

## Partie C : injection de commandes et LFI
5. *Command Injection* : `127.0.0.1; id`, `127.0.0.1 && whoami` — explique le rôle de `;` et `&&`.
6. *File Inclusion* : `?page=../../../../../../etc/passwd`. Explique la traversée de répertoires.
7. Pour les deux, relève les contournements possibles en niveau *Medium* et la correction en niveau *Impossible* (validation stricte, `escapeshellarg()`, liste blanche de pages).

## Questions
1. Pourquoi un jeton anti-CSRF empêche-t-il l'attaque de la Partie A ?
2. Pourquoi ne jamais faire confiance au `Content-Type` envoyé par le client pour valider un upload ?
3. Quelle est la racine commune entre injection de commandes, LFI et injection SQL (jour 15) ?

## Livrable (rapport)
- Preuve de la CSRF (mot de passe modifié) et explication du mécanisme `csrf.txt`.
- Capture du test d'upload (`phpinfo()`).
- Captures des injections de commandes et LFI avec les payloads utilisés.
- Tableau Low/Medium/Impossible pour chaque vulnérabilité.
- Réponses aux 3 questions.
