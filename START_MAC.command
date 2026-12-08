#!/bin/bash
cd "$(dirname "$0")" || exit 1
echo 'TalentFlow: локальный адрес http://localhost:8000/index.html'
python3 -m http.server 8000 &
PID=$!
sleep 2
open 'http://localhost:8000/index.html'
wait "$PID"
