#!/usr/bin/env bash
set -e

echo "Installing backend dependencies..."
cd backend
npm install

echo "Installing mobile dependencies..."
cd ../mobile
npm install

echo "Starting backend in a new process..."
cd ..
if command -v gnome-terminal >/dev/null 2>&1; then
  gnome-terminal -- bash -lc "cd backend && npm run dev; exec bash"
elif command -v konsole >/dev/null 2>&1; then
  konsole -e bash -c "cd backend && npm run dev; exec bash"
elif command -v xterm >/dev/null 2>&1; then
  xterm -e "cd backend && npm run dev"
else
  echo "Run backend manually: cd backend && npm run dev"
fi

if command -v gnome-terminal >/dev/null 2>&1; then
  gnome-terminal -- bash -lc "cd mobile && npm start; exec bash"
elif command -v konsole >/dev/null 2>&1; then
  konsole -e bash -c "cd mobile && npm start; exec bash"
elif command -v xterm >/dev/null 2>&1; then
  xterm -e "cd mobile && npm start"
else
  echo "Run mobile manually: cd mobile && npm start"
fi
