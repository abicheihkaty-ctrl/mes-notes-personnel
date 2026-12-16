# Registre des failles
# Analyse de la surface d'attaque — Mes notes

## 1. Acteurs

**Acteurs légitimes :**
- **Étudiant :** consulte ses notes et sa moyenne.
- **Enseignant :** saisit et modifie les notes des étudiants.
- **Administrateur :** gère les comptes, les utilisateurs et le fonctionnement de l'application.

**Acteurs potentiellement malveillants :**
- **Étudiant malveillant :** tente de consulter ou de modifier les notes d'un autre étudiant.
- **Utilisateur non authentifié :** tente d'accéder aux fonctionnalités réservées.
- **Attaquant externe :** cherche à exploiter une vulnérabilité pour accéder aux données ou perturber le service.
- **Enseignant ou administrateur malveillant :** peut abuser de ses privilèges.

## 2. Biens à protéger

Classement du plus sensible au moins sensible :

1. **Les notes et les résultats des étudiants :** leur confidentialité et leur intégrité doivent être protégées.
2. **Les données personnelles :** identité, informations de compte et données des étudiants.
3. **Les identifiants et les jetons d'authentification :** ils permettent d'accéder aux comptes.
4. **Les données de gestion :** informations relatives aux enseignants et aux administrateurs.
5. **La disponibilité de l'application :** les utilisateurs doivent pouvoir consulter leurs informations.
6. **Le code source et la configuration :** ils doivent être protégés contre les modifications non autorisées.

## 3. Points d'entrée

- Les pages web accessibles depuis le navigateur.
- Les formulaires de connexion et de saisie des notes.
- Les URL et les paramètres transmis dans les requêtes HTTP.
- Les points d'accès de l'API (endpoints).
- Les communications entre le navigateur et le serveur.
- Les dépendances et les composants logiciels utilisés par l'application.
- Les interfaces d'administration.

## 4. Trois scénarios d'attaque

1. Un étudiant essaie de consulter les notes d'un autre étudiant en modifiant l'identifiant présent dans une requête HTTP.
2. Un utilisateur non authentifié essaie de modifier les notes en accédant directement à un endpoint de l'API.
3. Un attaquant externe essaie de voler les identifiants d'un enseignant en utilisant une fausse page de connexion.