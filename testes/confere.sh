#!/bin/sh
# Toda receita precisa de um titulo e de dois ingredientes.
erros=0
for f in *.md; do
  case "$f" in README.md|CHANGELOG.md) continue ;; esac
  if ! head -n 1 "$f" | grep -q '^# '; then
    echo "$f: falta o titulo"
    erros=1
  fi
  if [ "$(grep -c '^- ' "$f")" -lt 2 ]; then
    echo "$f: faltam ingredientes"
    erros=1
  fi
done
if [ "$erros" -eq 0 ]; then echo "Todas as receitas estao completas."; fi
exit "$erros"
