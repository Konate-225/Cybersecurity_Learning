# Jour 19 : Cloud Computing

**Durée** : 2h · **Niveau** : Intermédiaire · **Module CEH 19**

## Objectifs
- Appliquer le Module 19 (`19. Cloud Computing.pdf`) : modèles de service (IaaS/PaaS/SaaS), responsabilité partagée.
- Auditer la configuration de sécurité de base d'un compte cloud gratuit que tu crées pour ce lab.
- Comprendre les erreurs de configuration les plus courantes (bucket public, clé API exposée, IAM trop permissif).

## Environnement
Un compte gratuit AWS/Azure/GCP (tiers gratuit) créé spécifiquement pour ce TP, ou un simulateur local type **LocalStack** si tu préfères rester hors ligne.

## Étapes
1. **Modèle de responsabilité partagée** : pour un service IaaS (VM), PaaS et SaaS que tu connais, note ce qui relève du fournisseur et ce qui relève de toi (patch OS, configuration applicative, données).
2. **Stockage objet** (S3/Blob/GCS) :
   - Crée un bucket/conteneur de test, dépose un fichier inoffensif.
   - Vérifie ses permissions : est-il accessible publiquement par erreur ? Teste avec `curl` l'URL publique du fichier.
   - Corrige la permission pour qu'il soit privé, puis reteste `curl` (doit échouer).
3. **Gestion des identités (IAM)** : crée un utilisateur de test avec le **principe du moindre privilège** (lecture seule sur ton bucket uniquement), puis vérifie qu'il ne peut pas effectuer d'autre action (ex. lister d'autres services).
4. **Clés API** : génère une clé d'API de test, puis simule une fuite (recherche `site:github.com "AWS_SECRET_ACCESS_KEY"` pour comprendre comment de vraies clés finissent exposées dans des dépôts publics — n'en copie ni n'en utilise aucune, c'est uniquement pour mesurer le risque). Révoque ta propre clé de test à la fin.
5. **Scanner de configuration (optionnel)** : si tu as un compte AWS de test, exécute `prowler` ou `ScoutSuite` et lis un seul rapport généré pour repérer 3 constats.
6. **Nettoyage** : supprime le bucket, l'utilisateur IAM et les clés de test pour ne pas laisser de ressources facturables ou exposées.

## Questions
1. Dans le modèle de responsabilité partagée, qui est responsable de la configuration d'un bucket S3 — le fournisseur ou le client ?
2. Pourquoi une clé API codée en dur dans un dépôt Git public est-elle l'une des causes de fuite les plus fréquentes ?
3. Qu'apporte le principe du moindre privilège en IAM par rapport à un compte « administrateur » unique ?

## Livrable (rapport)
- Capture du bucket avant correction (accessible) et après (privé), avec le test `curl`.
- Politique IAM de moindre privilège créée, en JSON ou capture de la console.
- 3 constats si tu as utilisé un scanner de configuration.
- Preuve du nettoyage des ressources de test.
- Réponses aux 3 questions.
