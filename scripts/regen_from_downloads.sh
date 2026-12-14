#!/usr/bin/env bash
# Regenera composiciones desde ficheros ya descargados (navegador/otra vía).
# No hace red. Uso:
#   bash scripts/regen_from_downloads.sh
set -euo pipefail

ROOT="/home/deploy/comisiones-watch"
cd "$ROOT"

if [ ! -d data/csv ] || [ -z "$(find data/csv -maxdepth 1 -type f -name '*.csv' -print -quit)" ]; then
  echo "Faltan CSV de composición en $ROOT/data/csv" >&2
  exit 1
fi
if [ ! -d data/opendata ] || [ -z "$(find data/opendata -maxdepth 1 -type f -name '*.csv' -print -quit)" ]; then
  echo "Faltan CSV de opendata en $ROOT/data/opendata" >&2
  exit 1
fi

python3 ingest_csv.py --csv-dir data/csv --db data/comisiones.db
python3 ingest_opendata.py --src-dir data/opendata --db data/comisiones.db
python3 build_site.py
echo "Regenerado desde descargas locales; no se ha consultado el Congreso."
