#!/bin/zsh
cd /Users/virajbashishtha/Documents/MyDoc/onedoc || exit 1

if ! lsof -i :5173 >/dev/null 2>&1; then
  nohup npm run dev -- --host 127.0.0.1 --port 5173 >/tmp/onedoc-vite.log 2>&1 &
  sleep 2
fi

open "http://127.0.0.1:5173/"
