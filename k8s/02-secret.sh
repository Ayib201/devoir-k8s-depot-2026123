set -euo pipefail

NAMESPACE="${NAMESPACE:-ex-2026123}"
DB_NAME="${DB_NAME:-isi_db}"

read -rsp "Mot de passe PostgreSQL (POSTGRES_PASSWORD) : " POSTGRES_PASSWORD
echo

if [[ -z "${POSTGRES_PASSWORD}" ]]; then
  echo "Erreur : le mot de passe ne peut pas être vide." >&2
  exit 1
fi

kubectl create secret generic db-secret \
  -n "${NAMESPACE}" \
  --from-literal=POSTGRES_USER=isi \
  --from-literal="POSTGRES_PASSWORD=${POSTGRES_PASSWORD}" \
  --from-literal="POSTGRES_DB=${DB_NAME}" \
  --dry-run=client -o yaml | kubectl apply -f -

echo "Secret db-secret appliqué dans le namespace ${NAMESPACE}."