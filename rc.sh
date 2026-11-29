# Funções do xeque no shell de quem joga, depois das do motor (pronto, dica, meta, reset…).
if [ -n "$XEQUE_TEX" ]; then  # trilha latex
compilar() {  # compila agora, sem gastar tentativa: ✓ ou o primeiro erro com a linha
  local t="${1:-main.tex}" b; b="${t%.tex}"
  if timeout 60 latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error "$t" >/dev/null 2>&1; then
    printf '\e[32m✓ %s.pdf\e[0m (%s pág.)\n' "$b" "$(pdfinfo "$b.pdf" 2>/dev/null | awk '/^Pages/{print $2}')"
  else
    printf '\e[31m✗ não compilou:\e[0m %s\n' "$(grep -m1 -E '^[^ :]+:[0-9]+: |^!' "$b.log" 2>/dev/null | sed 's#^\./##')"
    # onde o TeX parou: "l.12 \sectoin" e, embaixo, o resto da linha que ele nem leu
    awk '/^l\.[0-9]+ /{print "  " $0; getline; print "  " $0; exit}' "$b.log" 2>/dev/null
    printf '\e[2m(o log inteiro: less %s.log)\e[0m\n' "$b"
  fi
}
ver() {  # o objetivo e o seu PDF lado a lado; papers/evince recarregam a cada compilar
  local v f
  for v in papers evince ''; do [ -z "$v" ] || type -P "$v" >/dev/null && break; done
  [ -f "$XEQUE_ARENA/main.pdf" ] || compilar >/dev/null
  for f in "$XEQUE_ARENA/objetivo.pdf" "$XEQUE_ARENA/main.pdf"; do
    [ -f "$f" ] || continue
    if [ -n "$v" ]; then HOME="$XEQUE_CASA" setsid -f "$v" "$f" >/dev/null 2>&1; else gio open "$f"; fi
  done
}
code() { HOME="$XEQUE_CASA" command code "$@"; }  # com a home de verdade: extensões e nada de .vscode na arena
fi
