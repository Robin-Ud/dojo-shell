# Helpers do xeque pro ```check```, depois dos do motor (resp, em, existe, usou, intacto…).
# --- trilha latex: o arquivo é main.tex (troque com TEX=outro.tex antes de chamar) ---
TEX=main.tex
compila() {  # roda o latexmk do zero; se não compilar, mostra o primeiro erro com a linha
  local t="${1:-$TEX}" b="${1:-$TEX}"; b="${b%.tex}"
  [ -f "$t" ] || falha "$t não existe"
  timeout 60 latexmk -g -pdf -interaction=nonstopmode -halt-on-error -file-line-error "$t" >/dev/null 2>&1 \
    || falha "não compila: $(grep -m1 -E '^[^ :]+:[0-9]+: |^!' "$b.log" 2>/dev/null || echo "veja o $b.log")"
  PDF="$b.pdf"; LOG="$b.log"; AUX="$b.aux"; FLS="$b.fls"; }
# o texto do PDF numa linha só: acento composto (o pdftotext solta "a" + acento separado, e o
# í vem como ı sem pingo + acento, que o NFC sozinho não junta) e
# ligaduras desfeitas (ﬁ → fi). Hífen entre letras some dos DOIS lados da comparação: na
# quebra de linha não dá pra saber se "sexta-" + "feira" era hifenização ou hífen de verdade.
_sem_hifen() { sed -E 's/([^ ])- ([^ ])/\1\2/g; s/([^ ])-([^ ])/\1\2/g'; }
_pdftxt() { pdftotext -enc UTF-8 "${PDF:-${TEX%.tex}.pdf}" - 2>/dev/null \
  | python3 -c 'import sys, re, unicodedata; t = re.sub("ı(?=[\u0300-\u036f])", "i", sys.stdin.read())
sys.stdout.write(unicodedata.normalize("NFC", t))' \
  | tr -s ' \t\n\f' ' ' | sed 's/ﬁ/fi/g; s/ﬂ/fl/g; s/ﬀ/ff/g' | _sem_hifen; }
no_pdf() { _pdftxt | grep -qF -- "$(norm "$1" | _sem_hifen)" || falha "${2:-o PDF não mostra: $1}"; }
fora_do_pdf() { _pdftxt | grep -qF -- "$(norm "$1" | _sem_hifen)" && falha "${2:-o PDF ainda mostra: $1}"; return 0; }
_tex() { sed -E 's/(^|[^\\])%.*$/\1/' "${1:-$TEX}"; }  # o .tex sem os comentários
usou_tex() { _tex | grep -qE -- "$1" || falha "${2:-o .tex não usa $1}"; }
nao_usou_tex() { _tex | grep -qE -- "$1" && falha "${2:-o .tex ainda usa $1}"; return 0; }
secao() {  # secao section|subsection "Título" [numerada|sem]: o que o LaTeX anotou pro sumário no .aux
  local a="${AUX:-${TEX%.tex}.aux}"
  if [ "${3:-numerada}" = sem ]; then
    grep -qF "\\contentsline {$1}{$2}" "$a" 2>/dev/null || falha "${4:-não há $1 sem número \"$2\" no sumário}"
  else
    grep -F "\\contentsline {$1}{\\numberline {" "$a" 2>/dev/null | grep -qF "}$2}" \
      || falha "${4:-não há $1 numerada \"$2\"}"
  fi; }
paragrafos() {  # quantos parágrafos de texto tem o corpo: linhas de texto seguidas, cortadas por
  # linha em branco ou por uma linha que é só um comando (\section{...}, \tableofcontents)
  local n; n=$(_tex | awk '/\\begin\{document\}/{c=1; next} /\\end\{document\}/{c=0} !c{next}
    /^[[:space:]]*$/ || /^[[:space:]]*\\[[:alpha:]]+\*?(\[[^]]*\])?(\{[^}]*\})*[[:space:]]*$/ {t=0; next}
    {if (!t) n++; t=1} END{print n+0}')
  [ "$n" = "$1" ] || falha "${2:-o corpo tem $n parágrafo(s) de texto; eram pra ser $1}"; }
papel() { pdfinfo "${PDF:-${TEX%.tex}.pdf}" 2>/dev/null | grep '^Page size' | grep -qi -- "$1" || falha "${2:-a folha não é $1}"; }
carregou() { grep -q -- "^INPUT .*/$1\$" "${FLS:-${TEX%.tex}.fls}" 2>/dev/null || falha "${2:-não carregou $1}"; }
sem_aviso() { local a; a=$(grep -m1 -E "^(LaTeX|Package [[:alnum:]]+) Warning: .*${1:-}" "${LOG:-${TEX%.tex}.log}" 2>/dev/null) \
  && falha "${2:-aviso no log: $a}"; return 0; }
# fonte "trecho" italico|negrito|reto [msg]: em que fonte o trecho saiu. O pdftohtml dá a família
# de cada pedaço (CMTI10 = itálico, CMBX10 = negrito) mas corta no acento ("hortel˜" + "a"):
# junta os pedaços colados da mesma família e recompõe o acento antes de procurar.
fonte() {
  local saiu q
  saiu=$(pdftohtml -xml -i -stdout "${PDF:-${TEX%.tex}.pdf}" 2>/dev/null | python3 -c '
import sys, re, html, unicodedata
trecho, quer = sys.argv[1], sys.argv[2]
x = sys.stdin.read()
fam = dict(re.findall(r"<fontspec id=\"(\d+)\"[^>]*family=\"([^\"]*)\"", x))
def tipo(f):
    if re.search(r"CMTI|CMBXTI|CMSL|CMMI|Italic|Oblique", f, re.I): return "italico"
    if re.search(r"CMBX|Bold", f, re.I): return "negrito"
    return "reto"
ACENTO = {"˜": "̃", "´": "́", "`": "̀", "ˆ": "̂", "^": "̂", "¨": "̈", "¸": "̧"}
def limpa(t):
    t = re.sub(r"([˜´`ˆ^¨¸]) ?([A-Za-zı])", lambda m: m[2].replace("ı", "i") + ACENTO[m[1]], t)
    t = unicodedata.normalize("NFC", re.sub("ı(?=[̀-ͯ])", "i", t))
    t = re.sub(r"\s+", " ", t).strip()
    return re.sub(r"(\S)- ?(\S)", r"\1\2", t)
runs, fim = [], None
for left, width, font, txt in re.findall(r"<text top=\"\d+\" left=\"(\d+)\" width=\"(\d+)\"[^>]*font=\"(\d+)\">(.*?)</text>", x):
    t, k, left = html.unescape(re.sub(r"<[^>]+>", "", txt)), tipo(fam.get(font, "")), int(left)
    if runs and runs[-1][0] == k:  # colado no anterior (o acento faz encavalar) ou palavra nova
        runs[-1][1] += ("" if fim - 15 <= left <= fim + 2 else " ") + t
    else:
        runs.append([k, t])
    fim = left + int(width)
alvo = limpa(trecho)
achou = {k for k, t in runs if alvo in limpa(t)}
if quer in achou: sys.exit(0)
nome = {"italico": "em itálico", "negrito": "em negrito", "reto": "reto"}
print(" e ".join(nome[k] for k in sorted(achou)) or "-")
sys.exit(1)' "$1" "$2") && return 0
  [ "$saiu" = - ] && falha "${3:-o PDF não mostra: $1}"
  case $2 in italico) q='em itálico';; negrito) q='em negrito';; *) q=reto;; esac
  falha "${3:-\"$1\" saiu $saiu no PDF; era pra sair $q}"; }
