# Journal des tests — Séance 2

## Test 1 — httpbin /anything

Commande :
curl -s https://httpbin.org/anything -H "X-Binome: 7" -d '{"valeur": 15}'

Résultat :
- Méthode : POST
- X-Binome : 7
- Content-Type : application/x-www-form-urlencoded

Conclusion :
Le serveur a reçu la requête et a retourné les informations envoyées.

## Test 2 — Code HTTP 418

Commande :
curl -i https://httpbin.org/status/418

Résultat :
HTTP/1.1 418 Unknown

Message :
teapot

Conclusion :
Le serveur a retourné le code HTTP 418 avec le message teapot.

## Test 3 — Certificat HTTPS expiré

Commande :
curl https://expired.badssl.com ; echo "code de sortie : $?"

Résultat :
SEC_E_CERT_EXPIRED
code de sortie : 35

Conclusion :
curl a refusé la connexion car le certificat HTTPS a expiré.
## Étape 1 — Se connecter

### Test 1 : Connexion réussie

- Email : `etudiant1@fst.mr`
- Résultat : `200 OK`
- L'API retourne un jeton et les informations de l'utilisateur.
- ID : `3`
- Rôle : `etudiant`

### Test 2 : Mot de passe incorrect

- Résultat : `401 Unauthorized`
- Message : `E-mail ou mot de passe incorrect.`

### Test 3 : Email inconnu

- Résultat : `401 Unauthorized`
- Message : `E-mail ou mot de passe incorrect.`

### Observation

Les deux derniers tests retournent le même code HTTP et le même message.
## Étape 1 — Se connecter

### Test 1 : Connexion réussie
- Email : etudiant1@fst.mr
- Résultat : HTTP 200 OK
- Conclusion : authentification réussie, jeton reçu.

### Test 2 : Mot de passe incorrect
- Résultat : HTTP 401 Unauthorized
- Message : E-mail ou mot de passe incorrect.

### Test 3 : Email inexistant
- Résultat : HTTP 401 Unauthorized
- Message : E-mail ou mot de passe incorrect.
## Étape 2 — Parcourir l'API en étudiant

| Requête | Résultat |
|---|---|
| GET /api/moi | 200 OK — étudiant ID 3 |
| GET /api/matieres | 200 OK — 5 matières |
| GET /api/notes | 200 OK — 4 notes |
| GET /api/notes/1 | 200 OK — note 1, valeur 13 |
| GET /api/etudiants/3/moyenne | 200 OK — moyenne 12.72, admis true |
## Étape 3 — Essayer de tricher

| Test | Résultat | Observation |
|---|---|---|
| GET /api/notes?etudiant=4 | 200 OK | Retourne les notes de l'étudiant 3 |
| GET /api/notes/10 | 404 Not Found | Note introuvable |
| POST /api/notes avec le jeton étudiant | 403 Forbidden | Réservé aux enseignants |
| GET /api/etudiants sans jeton | 401 Unauthorized | Jeton absent |
| GET /api/etudiants avec jeton tronqué | 401 Unauthorized | Jeton invalide |
| GET /api/etudiants avec jeton falsifié | 401 Unauthorized | Jeton invalide |
## Étape 4 — Les écritures en enseignant

### 1. Création d'une note
- POST /api/notes
- Résultat : 201 Created
- Location : /api/notes/82

### 2. Modification de la note 82
- PATCH /api/notes/82
- Résultat : 200 OK
- Commentaire ajouté : Bien

### 3. Suppression de la note 82
- Premier DELETE : 204 No Content
- Deuxième DELETE : 404 Not Found
- Message : Note introuvable.

### 4. Validation des données
- Valeur 25 : 400 Bad Request
- Valeur "quinze" : 400 Bad Request
- Champ concerné : valeur
- Message : nombre entre 0 et 20, deux décimales au plus.

### 5. JSON mal formé
- Résultat : 400 Bad Request
- Message : JSON mal formé.

### 6. Deux POST identiques
- Premier POST : 201 Created, note 83
- Deuxième POST : 201 Created, note 84
- Résultat : deux notes ont été créées.
- Nombre total de notes après les tests : 83.

### 7. Modification de etudiantId
- PATCH /api/notes/1
- Corps : {"valeur":12,"etudiantId":9}
- Résultat : 200 OK
- La valeur est devenue 12.
- etudiantId est resté égal à 3.
## Étape 5 — Scénario de test

Commande exécutée :
./api/tests/scenario.sh

Résultat :
Les 13 tests ont obtenu les codes HTTP attendus.
- GET : 200
- Requêtes sans jeton ou avec jeton invalide : 401
- POST comme étudiant : 403
- POST comme enseignant : 201
- PATCH : 200
- DELETE : 204
- Deuxième DELETE : 404

Conclusion :
Le scénario automatique fonctionne correctement.
