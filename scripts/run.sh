#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SSH_KEY="$HOME/.ssh/team38_course"

if [[ ! -f "$SSH_KEY" ]]; then
    echo "SSH key not found: $SSH_KEY" >&2
    exit 1
fi

echo "Checking raw CSV size..."

ssh -i "$SSH_KEY" team38@171.22.73.82 \
    'if [ -f /srv/gpfdist/taxi_small.csv ]; then
        du -h /srv/gpfdist/taxi_small.csv
    else
        echo "Raw CSV file not found on server"
    fi'

SQL_FILES=(
    "$ROOT_DIR/sql/01_create_dashboard_data.sql"
    "$ROOT_DIR/sql/02_dashboard_metrics.sql"
    "$ROOT_DIR/sql/03_checks.sql"
)

for SQL_FILE in "${SQL_FILES[@]}"; do
    echo
    echo "Running $(basename "$SQL_FILE")..."

    ssh -i "$SSH_KEY" team38@171.22.73.82 \
        "source /usr/cloudberry-db/cloudberry-env.sh && psql -h team-05-nn -U team38 -d idp -v ON_ERROR_STOP=1" \
        < "$SQL_FILE"
done

echo
echo "All scripts completed successfully."
