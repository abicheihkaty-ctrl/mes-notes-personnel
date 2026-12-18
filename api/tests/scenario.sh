#!/usr/bin/env bash

B=http://localhost:3000

# Connexion étudiant
E=$(curl -s -X POST "$B/api/auth/connexion" \
  -H "Content-Type: application/json" \
  -d '{"email":"etudiant1@fst.mr","motDePasse":"Etu2026!"}' \
  | node -pe "JSON.parse(require('fs').readFileSync(0)).jeton")

# Connexion enseignant
T=$(curl -s -X POST "$B/api/auth/connexion" \
  -H "Content-Type: application/json" \
  -d '{"email":"prof@fst.mr","motDePasse":"Prof2026!"}' \
  | node -pe "JSON.parse(require('fs').readFileSync(0)).jeton")

# Fonction de vérification des codes HTTP
verifier() {
  description="$1"
  attendu="$2"
  shift 2

  obtenu=$(curl -s -o /dev/null -w "%{http_code}" "$@")

  echo "$description | Attendu: $attendu | Obtenu: $obtenu"
}

# Tests avec le compte étudiant
verifier "GET /api/moi" 200 "$B/api/moi" \
  -H "Authorization: Bearer $E"

verifier "GET /api/matieres" 200 "$B/api/matieres" \
  -H "Authorization: Bearer $E"

verifier "GET /api/notes" 200 "$B/api/notes" \
  -H "Authorization: Bearer $E"

verifier "GET /api/notes/1" 200 "$B/api/notes/1" \
  -H "Authorization: Bearer $E"

verifier "GET /api/etudiants/3/moyenne" 200 "$B/api/etudiants/3/moyenne" \
  -H "Authorization: Bearer $E"

# Tests avec le compte enseignant
verifier "GET /api/etudiants" 200 "$B/api/etudiants" \
  -H "Authorization: Bearer $T"

# Tests de sécurité avec le compte étudiant
verifier "GET /api/etudiants sans jeton" 401 "$B/api/etudiants"

verifier "GET /api/etudiants avec jeton invalide" 401 "$B/api/etudiants" \
  -H "Authorization: Bearer abc123"

verifier "POST /api/notes comme étudiant" 403 "$B/api/notes" \
  -X POST \
  -H "Authorization: Bearer $E" \
  -H "Content-Type: application/json" \
  -d '{"etudiantId":3,"matiereId":1,"valeur":20}'

# Tests d'écriture avec le compte enseignant

REPONSE=$(curl -s -w '\n%{http_code}' -X POST "$B/api/notes" \
  -H "Authorization: Bearer $T" \
  -H "Content-Type: application/json" \
  -d '{"etudiantId":4,"matiereId":1,"valeur":14}')

OBTENU=$(printf '%s\n' "$REPONSE" | tail -n 1)
CORPS=$(printf '%s\n' "$REPONSE" | sed '$d')

echo "POST /api/notes | Attendu: 201 | Obtenu: $OBTENU"

ID=$(printf '%s' "$CORPS" | node -pe "JSON.parse(require('fs').readFileSync(0)).id")

verifier "PATCH /api/notes/$ID" 200 "$B/api/notes/$ID" \
  -X PATCH \
  -H "Authorization: Bearer $T" \
  -H "Content-Type: application/json" \
  -d '{"valeur":12}'

verifier "DELETE /api/notes/$ID" 204 "$B/api/notes/$ID" \
  -X DELETE \
  -H "Authorization: Bearer $T"

verifier "Second DELETE /api/notes/$ID" 404 "$B/api/notes/$ID" \
  -X DELETE \
  -H "Authorization: Bearer $T"
