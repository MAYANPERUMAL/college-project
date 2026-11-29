#!/bin/bash
set -e

echo "Building TechMart project on Vercel..."

if command -v uv >/dev/null 2>&1; then
  uv venv .vercel_venv --python 3.12
  uv pip install --python .vercel_venv/bin/python -r requirements.txt
  .vercel_venv/bin/python manage.py collectstatic --noinput --clear
  rm -rf .vercel_venv
else
  PYTHON_BIN="python3"
  if command -v python3.12 >/dev/null 2>&1; then
    PYTHON_BIN="python3.12"
  fi
  $PYTHON_BIN -m pip install --break-system-packages -r requirements.txt 2>/dev/null || $PYTHON_BIN -m pip install -r requirements.txt
  $PYTHON_BIN manage.py collectstatic --noinput --clear
fi

rm -rf staticfiles_build
mkdir -p staticfiles_build
cp -r staticfiles staticfiles_build/static

echo "Build complete."
