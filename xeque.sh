#!/bin/bash
DIR="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"
# O motor (dojo) mora num repo à parte. Quem atualizou o xeque antes de ter o dojo
# recebe ele aqui, uma vez só; depois o `xeque atualizar` puxa os dois.
DOJO="${DOJO_DIR:-$HOME/.local/share/dojo}"
if [ ! -f "$DOJO/dojo/__init__.py" ] && [ ! -f "$DIR/../dojo/dojo/__init__.py" ]; then
  echo "baixando o motor do xeque (dojo) em $DOJO…" >&2
  mkdir -p "$(dirname "$DOJO")"
  git clone -q "${DOJO_REPO:-https://github.com/Robin-Ud/dojo.git}" "$DOJO" \
    || { echo "não deu pra baixar o dojo: confira a internet e rode de novo" >&2; exit 1; }
fi
python3 "$DIR/xeque.py" "$@"
