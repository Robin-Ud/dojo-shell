# Trilha latex

Formato igual ao de `sistema.md` (`> etapa: N`; sem rating = lição, com rating =
puzzle; `> tipo: fazer | arrumar`). Todo item leva `> requer: latexmk, pdftotext`
(sem TeX instalado, a trilha some).

A arena tem `main.tex` e, quase sempre, `objetivo.pdf` (feito no setup com
`alvo <<'EOF' ... EOF`: compila fora da arena, o fonte do objetivo não aparece).
Na arena: `compilar` (não gasta tentativa), `ver` (abre objetivo e o seu PDF),
`code main.tex`.

Check: `compila` primeiro (define `$PDF`, `$LOG`, `$AUX`, `$FLS`), depois
`no_pdf`/`fora_do_pdf` (texto do PDF), `usou_tex`/`nao_usou_tex` (regex no .tex
sem comentários), `secao section "Título" [sem]` (o .aux), `paragrafos N`,
`papel a4`, `carregou size12.clo` (o .fls), `sem_aviso [regex]`.
A solução reescreve o `main.tex` (heredoc ou `sed`).
