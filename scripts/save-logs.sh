#!/bin/bash
BASE_DIR="./logs"
mkdir -p "$BASE_DIR"

containers=$(docker ps -a --format "{{.Names}}")

for name in $containers; do
  log_dir="$BASE_DIR/$name"
  mkdir -p "$log_dir"
  log_file="$log_dir/container_$(date +%F).log"
  echo ">> Guardando logs de $name en $log_file"
  docker logs -f "$name" >"$log_file" 2>&1 &
done
