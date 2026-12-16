# Jour 20 : Cryptography

**Durée** : 2h · **Niveau** : Intermédiaire · **Module CEH 20 (dernier module technique)**

## Objectifs
- Appliquer le Module 20 (`20. Cryptography.pdf`) : chiffrement symétrique/asymétrique, hachage, PKI, TLS.
- Manipuler OpenSSL pour chiffrer, signer et vérifier des données.
- Observer un certificat TLS et comprendre la chaîne de confiance.

## Étapes
1. **Hachage** :
   ```bash
   echo -n "motdepasse" | sha256sum
   echo -n "motdepasse" | md5sum
   ```
   Explique pourquoi MD5 n'est plus considéré sûr pour les mots de passe.
2. **Chiffrement symétrique (AES)** :
   ```bash
   openssl enc -aes-256-cbc -salt -in secret.txt -out secret.enc -pbkdf2
   openssl enc -d -aes-256-cbc -in secret.enc -out secret_dec.txt -pbkdf2
   diff secret.txt secret_dec.txt
   ```
3. **Chiffrement asymétrique (RSA)** :
   ```bash
   openssl genpkey -algorithm RSA -out priv.pem -pkeyopt rsa_keygen_bits:2048
   openssl rsa -in priv.pem -pubout -out pub.pem
   openssl pkeyutl -encrypt -pubin -inkey pub.pem -in secret.txt -out secret_rsa.enc
   openssl pkeyutl -decrypt -inkey priv.pem -in secret_rsa.enc -out secret_rsa_dec.txt
   ```
4. **Signature numérique** :
   ```bash
   openssl dgst -sha256 -sign priv.pem -out secret.sig secret.txt
   openssl dgst -sha256 -verify pub.pem -signature secret.sig secret.txt
   ```
5. **Certificat auto-signé et chaîne de confiance** :
   ```bash
   openssl req -x509 -newkey rsa:2048 -keyout key.pem -out cert.pem -days 365 -nodes
   openssl x509 -in cert.pem -noout -text | head -30
   ```
6. **Observer un vrai certificat TLS** : `openssl s_client -connect certifiedhacker.com:443 -servername certifiedhacker.com </dev/null 2>/dev/null | openssl x509 -noout -issuer -subject -dates`.

## Questions
1. Pourquoi le chiffrement asymétrique est-il plus lent que le symétrique, et pourquoi TLS combine-t-il les deux ?
2. Quelle différence entre hachage et chiffrement ? Pourquoi un mot de passe doit-il être haché et non chiffré ?
3. Qu'est-ce qu'une autorité de certification et pourquoi un certificat auto-signé déclenche-t-il une alerte du navigateur ?

## Livrable (rapport)
- Preuves de chaque opération OpenSSL (hachage, chiffrement/déchiffrement symétrique et asymétrique, signature vérifiée).
- Lecture annotée du certificat auto-signé et du certificat réel observé.
- Réponses aux 3 questions.
- **Bilan des modules techniques CEH (1 à 20)** : 10 lignes récapitulant, module par module, la technique apprise et sa contre-mesure.
