#!/bin/sh
# Starts the stack and loads the workflow and its credentials into n8n.
# Run again after changing .env or the workflow file.
set -e
cd "$(dirname "$0")"

docker compose up -d
echo "Waiting for n8n..."
until curl -sf http://localhost:5678/healthz >/dev/null; do sleep 2; done

docker compose exec -T n8n sh -c '
  node /tools/make-credentials.js > /tmp/creds.json &&
  n8n import:credentials --input=/tmp/creds.json; rm -f /tmp/creds.json
  n8n import:workflow --separate --input=/workflows &&
  for id in leadCore00000001 leadFormEntry001 leadHookEntry001; do
    n8n publish:workflow --id=$id
  done
'

docker compose restart n8n
until curl -sf http://localhost:5678/healthz >/dev/null; do sleep 2; done
sleep 8  # published workflows register their webhooks a few seconds after /healthz
echo
echo "Form:    http://localhost:5678/form/quote"
echo "Webhook: POST http://localhost:5678/webhook/lead"
echo "Editor:  http://localhost:5678"
