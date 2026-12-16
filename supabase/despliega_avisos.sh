#!/bin/bash
# Monta el aviso del descanso fuera de la app (notificaciones push propias, sin ntfy).
# Se puede repetir sin miedo. Necesita `supabase login` hecho una vez.
#   bash supabase/despliega_avisos.sh
set -euo pipefail
REF="${REF:-ocrmaythsawmuotoqvzr}"
RAIZ="$(cd "$(dirname "$0")/.." && pwd)"; cd "$RAIZ"
CLAVES="${CLAVES:-$HOME/Documents/Cuaderno de Fuerza/Claves_avisos_Cuaderno_nuevas_261119.txt}"
PUB=$(awk '/^Valor:/{print $2}' "$CLAVES" | sed -n 1p)
PRV=$(awk '/^Valor:/{print $2}' "$CLAVES" | sed -n 2p)
grep -q "$PUB" index.html || { echo "La clave publica de index.html no coincide con $CLAVES"; exit 1; }

echo "1. Tabla de avisos y reloj cada 10 segundos"
supabase db query --remote="$REF" --yes -f push.sql >/dev/null
echo "2. Funcion empuja (sin Verify JWT: la llama el reloj)"
supabase functions deploy empuja --remote="$REF" --use-api --yes --no-verify-jwt >/dev/null
echo "3. Claves VAPID en los secretos"
supabase secrets set --remote="$REF" --yes "VAPID_PUBLICA=$PUB" "VAPID_PRIVADA=$PRV" >/dev/null
echo "4. Comprobacion"
supabase db query --remote="$REF" --yes "select jobname, schedule, active from cron.job where jobname = 'avisos-cada-10s'"
echo "Hecho. En el movil: Ajustes, Aviso fuera de la app, Activar avisos y Probar aviso."
