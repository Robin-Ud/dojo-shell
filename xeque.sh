#!/bin/bash
# Ponte de migração: o xeque virou a cultura shell do dojo (`dojo shell`).
# Quem instalou o xeque tem ~/.local/bin/xeque → ~/xeque/xeque.sh, e o `xeque atualizar`
# antigo só faz git pull aqui: este script é o que ele encontra. Ele instala o dojo, o SetDojo.sh
# move esta pasta pra ~/.local/share/dojo-shell e apaga o comando `xeque`.
# Pode sair do repo quando todos tiverem migrado.
echo "o xeque virou \`dojo shell\`; instalando o dojo…"
# exec porque o SetDojo vai mover a pasta onde este script está
DOJO_DIR=${DOJO_DIR:-$HOME/.local/share/dojo}
alvo=${DOJO_SETUP:-}
if [ -z "$alvo" ] && [ -f "$DOJO_DIR/SetDojo.sh" ]; then alvo=$DOJO_DIR/SetDojo.sh; fi
if [ -f "$alvo" ]; then exec bash "$alvo" "$@"; fi
exec bash -c "$(curl -fsSL "${alvo:-https://raw.githubusercontent.com/Robin-Ud/dojo/main/SetDojo.sh}")" dojo-setup "$@"
