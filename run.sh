#!/bin/bash
set -e

source ./config.env

WORK=$(pwd)
STAMP=$(date +%Y%m%d%H%M%S)
LOG="$WORK/logs/run.log"

mkdir -p "$WORK/logs" "$WORK/out" "$WORK/backups"

log() {
    local level=$1
    local msg=$2
    echo "$(date +'%Y-%m-%d %H:%M:%S') [$level] $msg" | tee -a "$LOG"
}

db_query() {
    sudo mysql -N -e "$1" "$DB"
}

dump_db() {
    sudo mysqldump "$DB" > "$1"
}

run_task() {
    db_query "START TRANSACTION; INSERT INTO orders_archive SELECT o.* FROM orders o WHERE o.event_at < DATE_SUB('$AS_OF',INTERVAL 90 DAY) AND NOT EXISTS(SELECT 1 FROM orders_archive a WHERE a.id=o.id); DELETE FROM orders WHERE event_at < DATE_SUB('$AS_OF',INTERVAL 90 DAY); COMMIT;"
    db_query "SELECT 'orders',COUNT(*) FROM orders UNION ALL SELECT 'orders_archive',COUNT(*) FROM orders_archive;" > "$WORK/out/archive-counts.txt"
    log INFO "orders archived"
}

log INFO "START"
run_task
log INFO "END"
