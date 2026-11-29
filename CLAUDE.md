# CLAUDE.md

Tutor + puzzles de terminal com rating Elo. Python puro, stdlib, sem packaging.
É uma **cultura** do **dojo** (`~/deving/estudos/dojo`, o motor num repo à parte: arena, check,
dicas, Elo, fichas, trilhas, menu). Aqui fica o conteúdo e o que é só do shell; mexer no motor
segue o CLAUDE.md de lá, e o teste dele é este `xeque_test.sh`.
Pra quem joga aprender shell fazendo — não resolver por ele. Repo público
(github.com/Robin-Ud/xeque); amigos instalam com `SetXeque.sh` e atualizam com `xeque atualizar`.

## Rodar
```bash
xeque                 # symlink ~/.local/bin/xeque → xeque.sh (acha o dojo; baixa na 1ª vez)
./xeque_test.sh       # teste isolado em /tmp (não toca o pessoal/)
./xeque.sh validar    # só o conteúdo
```

## Estrutura
```
xeque.py        ← os ganchos do xeque no dojo: PATH por etapa (busybox), `xeque mapa`,
                  anúncio de etapa, "o que estava por trás" da sistema, aviso sem TeX
setup.sh        ← helpers do xeque pro ```setup``` (gera_*, alvo), depois dos do motor
check.sh        ← helpers do xeque pro ```check``` (os do latex), depois dos do motor
rc.sh           ← funções do xeque no bash da arena (compilar, ver, code), depois das do motor
licoes.md       ← tutor (livre), ordem = ordem do arquivo
puzzles.md      ← puzzles (livre), `## id · rating · título`
nativo.md       ← trilha (nativo): lições e puzzles com `> etapa: N`
sistema.md      ← trilha sistema: igual, + `> tipo:`, `> requer:`, `> sem:`
latex.md        ← trilha latex: igual à sistema (`> tipo: fazer | arrumar`, `> requer: latexmk, pdftotext`)
fichas_latex.md ← `## nome · ano`; linhas `núcleo`/`pacote`/`classe` (de onde vem) + `cuidado`
fichas_sistema.md ← fichas de pasta (`## /etc`), arquivo e conceito; viram o `xeque mapa`
fichas.md       ← `## cmd · ano`, `> etapa: N`, `> resumo:`: história + camadas + cuidado
curiosidades.md ← `## id · onde · título`, `> tente:` (obrigatório), `> requer:`; sem rating, uma por dia (item 8 do menu)
configs.json    ← vai pro git; pessoal/configs.json vai por cima (`carregar_cfg`). O bloco
                  `cultura` diz ao dojo as trilhas e as chaves de cada uma (ver CULTURA.md do dojo)
pessoal/        ← fora do git, tudo de quem joga (no note do Matheus é symlink do stow pro ~/.pessoal);
                  `migrar_pessoal` traz o estado solto na raiz das instalações antigas
  historico.csv   ← append-only (exceção: `recalcular` regrava rating_*, original em .bak); rating atual = último rating_depois da categoria
  tentativas.jsonl ← append-only; comandos de cada tentativa (pro tutor revisar)
  atual.json      ← só existe com puzzle aberto: id, arena, ctl (o tutor lê)
  shell_hist      ← ↑ entre puzzles (últimos 2000); só memória, ctl/hist segue limpo
  shell_hist_nativo ← idem, só da trilha (pra ↑ não sugerir tree/bat)
  curiosidades_vistas.txt ← append-only; a vista não volta no sorteio do dia
  fichas_lidas.txt ← append-only; ficha passada no leitor ou aberta pelo nome (`xeque ficha` retoma da 1ª que falta)
  configs.json    ← ajustes locais (era configs.local.json na raiz)
  tema/           ← itens com o mesmo id trocam os do base (`carregar_itens`); caminho relativo ao pessoal/
SetXeque.sh     ← instalador idempotente (apt/dnf/pacman); --chave liga ssh+Tailscale, --remover-acesso desfaz
chaves/matheus.pub ← a chave que o acesso remoto autoriza (~/.ssh/xeque_amigos_ed25519 do Matheus)
```

## Formato de item (licoes.md / puzzles.md)
`> dica:` (várias, em ordem), `> solucao:` (várias linhas, viram um script),
`> tags:`, `> inicio:` (pasta inicial relativa à arena), `> fichas: a, b` (lição:
obrigatório; o resumo de cada ficha vai no topo da missão, e as não lidas abrem
inteiras antes da arena — a ficha trava só o item que aponta pra ela, `ler_antes`), blocos ```` ```setup ```` e
```` ```check ````. Setup roda com `set -e` e helpers `arq`, `bytes`, `quando`, `awkr`
(SETUP_PRELUDE do dojo) e `gera_estacao`, `gera_gastos` (base), `gera_amostras` (tema agro
do Matheus) e `alvo` (setup.sh). Check tem `resp`, `resp_num`,
`resp_arquivo`, `em`, `existe`, `sumiu`, `nenhum`, `usou`, `intacto`,
`intacto_exceto`, `falha` (CHECK_PRELUDE do dojo; os do latex no check.sh); `$ORIG` = cópia intocada pós-setup.
Item é pergunta se o check chama `resp*`. Resposta certa no conteúdo e errada só
no formato (acento/espaço em `resp`, unidade em `resp_num`: `7.3mm`) sai com 3 =
"quase", que não gasta tentativa.

## Regras
- Mexeu em conteúdo → `./xeque.sh validar` tem que dar 0 falhas: arena crua
  FALHA no check e a solução PASSA. Respostas fixas em `> solucao: responder X`
  precisam bater com o dado gerado (prefira check calculando em `$ORIG`).
- Dica é escada, nunca a solução: (1) no que pensar, sem comando; (2) qual
  ferramenta/flag, sem a linha montada; (3) formato com buraco `___`, só nos
  difíceis. A solução só aparece no `desisto`. O `validar` reprova dica com trecho
  entre crases ≥80% parecido com uma linha da solução, ou que contenha a resposta.
- Solução = o caminho de quem não conhece a arena: quando depende de nome, coluna
  ou conteúdo que o enunciado não dá, ela olha antes de agir (`ls`, `head`, `tar -t`,
  `find` sem `-delete`). É o que aparece como "solução de referência" no fim.
- Pergunta com resposta única: ao gerar dado aleatório, garanta que não há empate.
- Na trilha quem joga usa o busybox e o check usa o GNU: a resposta tem que bater
  nos dois. Ex.: texto pra `wc -w` sem palavra só de acento (`é`, `à`), que o
  `wc` do busybox não conta.
- Setup determinístico e igual em qualquer awk: sorteio só com `awkr` +
  `semente(s)`/`rnd()` (o `rand()` muda entre gawk, mawk e busybox e a resposta
  fixa deixaria de bater). Nada de `$RANDOM`.
- Público: nada pessoal no que vai pro git — nem nome de gente real, instituição,
  projeto, senha que pareça de verdade. O base é neutro (faculdade, república,
  Downloads); a cor de cada um vai no `pessoal/tema/`. Item novo entra no base, com id
  estável (o histórico e os temas apontam pelo id). Mudou o base → `validar` sem
  o pessoal/configs.json (é o que o `xeque_test.sh` faz) e com ele (o tema mesclado).
- Commit com o e-mail noreply do GitHub (configurado no repo), nunca o gmail.
  Padrão de mensagem no `~/.claude/CLAUDE.md` (Conventional Commits). Escopos:
  `arena`, `check`, `rating`, `trilha`, `sistema`, `latex`, `curiosidades`, `fichas`, `menu`,
  `instalador`, `readme`; conteúdo é `content(nativo|puzzles|licoes|sistema|latex|fichas|curiosidades)`.
  O `git log --oneline` é o changelog que o `xeque atualizar` mostra pros amigos.
- HOME=arena dentro do shell; XDG_* continuam na home real (nvim/bat com config).
- `ctl/tutor` existe → o Claude ajudou no meio; conta como +1 dica.
- Rating: score = `nota()` (ok 1, ajuda parcial, resto 0), pesos em configs.json.
  Repetido (`ja_desfecho`: já fez ok/ajuda/desistiu) → K × `peso_repeticao` se ganhou,
  × `peso_repeticao_perda` se perdeu.
- Não ensinar alias que substitui comando clássico (rg≠grep, fd≠find).
- Duas categorias, Elo separado: `categoria(modo)` → `nativo` (modos `nativo`,
  `nativo-licao`) ou `livre` (`puzzle`, `dia`). Lição (`tutor`, `nativo-licao`) não tem rating.
- Do dia: `pool_do_dia` = livres + puzzles das etapas abertas de cada trilha (etapa de
  **ontem**, pra o de hoje não trocar ao desbloquear); sha1 da data escolhe. Caiu de
  trilha → modo `{t}-dia`: roda com o ambiente dela (`rodar_dia`), Elo dela, e conta
  pro desbloqueio (`limpos_recentes`). `e_dia(modo)` reconhece os dois.
  `"dia": "revisao"` no pessoal/configs.json (o Matheus usa): só o que já foi jogado até
  ontem, de todas as trilhas e do livre — revisão, nada novo.
- Trilha: arena ganha `raiz/bin` com symlinks pro busybox (ou pro /usr/bin na camada
  gnu) só dos `cmds` das etapas 1..N (configs.json → `trilha`). RC e check rodam com
  `$XEQUE_PATH_REAL`. Desbloqueio = `desbloqueio.limpos` ids diferentes ok entre os
  últimos `janela` jogos da etapa. O `validar` roda a solução com o PATH da etapa
  do item; cada etapa precisa de ≥ `limpos` puzzles.
- Ficha: dizer a camada de cada flag (POSIX × GNU × Mac/BSD), uma história curta
  e verdadeira (na dúvida sobre data ou autor, escreva a época: "anos 70"), um
  `> resumo:` de uma linha e uma linha `cuidado` (quando NÃO usar). O `validar`
  cobra resumo, cuidado, e que a lição só aponte ficha que existe na etapa dela.
  No livre todas as fichas valem; na trilha, só as das etapas 1..N.
- Curiosidade: atalho/truque **conferido** na ferramenta (ble.sh e readline puro, kitty, less, vim);
  ferramenta que nem todo mundo usa leva `> requer:` (some se não tiver). Nada de atalho remapeado
  por config pessoal: só o padrão da ferramenta.
- Puzzle que exige ferramenta (`usou`) tem que dizer a regra no enunciado ("sem loop").

## Trilha sistema
- Categoria `sistema` (modos `sistema`, `sistema-licao`), Elo próprio, etapas em
  `configs.json` → `trilha_sistema` (`nome`, `sobre`), desbloqueio em `desbloqueio_sistema`.
  As funções de trilha recebem `t` (`'nativo'` | `'sistema'`); `trilha_cfg(cfg, t)`.
- Trava: `travar()` (landlock via ctypes, syscalls 444–446) no `preexec_fn` do bash,
  da solução e do check no `validar`. Escreve só na raiz da arena, em `/dev` e no
  `fichas_lidas.txt`. NO_NEW_PRIVS junto (o sudo não roda). TMPDIR e XDG_STATE/CACHE
  vão pra raiz; `$XEQUE_CASA` = home real (só leitura). Não usar bwrap: user namespace
  mostra root como nobody e o AppArmor do Mint bloqueia.
- `> tipo: investigar | fazer | arrumar`; `> requer: a|b, c` (comando, caminho,
  `systemd` ou `tex:pacote` = `pacote.sty` na árvore do TeX Live; o item some na
  máquina que não tem e o `validar` mostra "pulado");
  `> sem: cmd` (impostor na frente do PATH + `nao_usou cmd` no check).
- Check extra: `$DISTRO` (fedora | debian | outro), `resp_um_de`, `nao_usou`,
  `$SHELL_PID` (o shell de quem joga; o `validar` roda o check como filho do shell
  da solução, igual ao `pronto`).
- Detetive = o check calcula a verdade na hora (`resp "$(uname -r)"`); a solução
  termina em `responder "$(...)"`. Só fato **estável** (nada de memória livre,
  uptime, PID que muda). Portável: mawk e dash no Mint, gawk e bash no Fedora.
- Ficha de sistema: o que é, história curta e verdadeira, linhas `olhe`, `Fedora`,
  `Mint`, `cuidado` (e `FHS`/`POSIX`/`GNU` quando servir). Nome com `/` vira arquivo
  `%etc%fstab.txt` no ctl; `ficha /etc` na arena acha.
- Testar no Mint: imagem `docker.io/linuxmintd/mint22-amd64` no podman (sem systemd
  de PID 1: os `requer: systemd` aparecem pulados). O kernel do container é o do
  host, então a ABI 4 do landlock do Mint real não é testada assim.
- Pesquisa que embasou as etapas (fora do git): `pessoal/pesquisa/Trilha sistema do xeque/`.

## Trilha latex
- Categoria `latex` (modos `latex`, `latex-licao`), Elo próprio, etapas em `trilha_latex`,
  desbloqueio em `desbloqueio_latex`. Sem trava nem PATH cortado: o shell é o normal.
- `env_arena(tex=True)` liga `$XEQUE_TEX` (o RC define `compilar`, `ver`, `code`) e `$XEQUE_CASA`
  (leitor de PDF e VS Code abrem com a home real; senão o code criaria `.vscode` na arena).
- Setup: `alvo <<'EOF' … EOF` compila o objetivo **fora** da arena e deixa só `objetivo.pdf`.
- Referência: quem joga não vê o script da solução (`cat > main.tex`, `sed -i`), e sim o que
  muda no arquivo: `solucao_diff` roda a solução numa cópia do orig e mostra as linhas trocadas
  (no fim e no `desisto`). A solução pode ser o jeito mais curto de chegar no arquivo final.
- Check: `compila` primeiro (`latexmk -g`, falha com a linha `main.tex:N:` do log; define
  `$PDF $LOG $AUX $FLS`), aí `no_pdf`/`fora_do_pdf` (pdftotext numa linha, em NFC com o ı+acento virando í, sem
  ligadura, e hífen entre letras ignorado dos dois lados: "sexta-" na quebra pode ser hífen de verdade), `usou_tex`/`nao_usou_tex` (regex no .tex sem `%`), `secao section "T" [sem]`
  (o `\contentsline` do .aux, que sai em UTF-8 puro), `paragrafos N`, `papel a4|letter`,
  `carregou ARQ` (o .fls, que não quebra linha como o .log), `sem_aviso [regex]`.
- `fonte "trecho" italico|negrito|reto`: a família de cada pedaço no `pdftohtml -xml` (CMTI = itálico,
  CMBX = negrito); junta os pedaços colados e recompõe o acento (o pdftohtml corta em "hortel˜" + "a").
  Item que usa leva `pdftohtml` no `> requer:`. Serve pra conferir ênfase pelo efeito.
- Ficha latex: além de resumo e `cuidado`, `> papel: base | uso` (base = o mecanismo, pra entender;
  uso = o que vai no arquivo de verdade) e uma linha `exemplo` de relatório, TCC ou artigo. O `validar`
  cobra os dois. A etiqueta aparece no topo da lição e no cabeçalho da ficha.
- O TeX Live do Fedora já sai em A4: puzzle de papel começa com `letterpaper` explícito.
- Conferir pelo efeito (PDF, .aux) e pelo jeito (`usou_tex`) juntos: só o PDF deixa passar
  negrito fingindo de seção; só o .tex deixa passar o que não compila.

@pessoal/CLAUDE.md
