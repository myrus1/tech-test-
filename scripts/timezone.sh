#!/bin/bash
containers=(python-container react-container springboot-container node-container web-container sql-container)

for name in "${containers[@]}"; do
  echo ">> Reiniciando $name con TZ America/Argentina/Buenos_Aires"
  docker rm -f "$name" >/dev/null 2>&1
  docker run -d --name "$name" -e TZ=America/Argentina/Buenos_Aires "$name"
done