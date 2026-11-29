# xeque ♞

`:Tutor` do terminal + puzzles com rating, estilo chess.com — puro Python, zero deps.

![Um puzzle do xeque no meio da tentativa](docs/xeque.png)

Cada desafio monta uma **arena descartável** em `/tmp` e abre um **bash de verdade**
lá dentro. Você resolve com comandos reais; o xeque confere o resultado
(arquivos, pasta onde você parou, ou a resposta que você deu).

## Instalar

Linux (Mint, Ubuntu, Debian, Fedora, Arch). Funciona com qualquer shell no dia a
dia (fish, zsh...): o xeque abre o bash dele dentro da arena.

```bash
curl -fsSL https://raw.githubusercontent.com/Robin-Ud/xeque/main/SetXeque.sh | bash
```

Instala o que falta (git, python3 ≥ 3.10, busybox), baixa em `~/xeque`, baixa o motor
([dojo](https://github.com/Robin-Ud/dojo)) em `~/.local/share/dojo`, cria os comandos `xeque`
e `dojo` e roda o teste na sua máquina. Com `--chave tskey-...` (o Matheus
te manda) ele também libera acesso por ssh via Tailscale, só com chave, depois de
perguntar; `~/xeque/SetXeque.sh --remover-acesso` desfaz.

Atualizar: `xeque atualizar` (git pull do xeque e do dojo). Seus dados ficam na pasta `pessoal/`, fora do
git, e nunca são tocados: histórico, configs e tema. (Instalação de antes da
`pessoal/` migra sozinha no primeiro uso.)

### Do dia só de revisão

Por padrão o do dia pode trazer qualquer puzzle livre ou de etapa já aberta, inclusive um que
você nunca viu. Com `{"dia": "revisao"}` no `pessoal/configs.json` ele sorteia só entre os
que você já jogou, de todas as trilhas: revisão pura.

### Tema próprio

O conteúdo base é neutro (faculdade, república, Downloads). Pra deixar com a sua
cara, crie `pessoal/tema/licoes.md`, `pessoal/tema/puzzles.md` ou `pessoal/tema/nativo.md`
com itens de **mesmo id** (o do tema troca o do base; o que faltar vem do base) e
ponha `{"tema": "tema"}` no `pessoal/configs.json`. Rode `xeque validar` depois.

## Uso

```bash
xeque              # menu: trilhas (nativo, sistema, latex), tutor, puzzle, do dia, stats, fichas, rever, curiosidade
xeque trilha       # trilha nativa: próxima lição/puzzle da sua etapa
xeque sistema      # trilha sistema: a máquina por dentro (camadas, pastas, processos...)
xeque latex        # trilha latex: documentos, do esqueleto ao TCC em ABNT
xeque mapa         # a árvore desde o /, uma linha por pasta, com o que ela guarda
xeque ficha        # leitor: retoma da primeira ficha não lida (Enter · v volta · q depois)
xeque ficha cmd    # uma ficha (história e camadas POSIX/GNU/Mac), com pager
xeque ficha /etc   # ficha de pasta (o que é, Fedora × Mint, cuidado)
xeque ficha lista  # todas por etapa, • nas não lidas
xeque curiosidade  # um atalho/truque que você não conhece (Alt+., Ctrl+X Ctrl+E, less, kitty…); Enter traz outro
xeque curiosidade lista  # todas, • nas não vistas
xeque tutor        # continua de onde parou (xeque tutor 7 → lição 07)
xeque puzzle       # puzzle perto do seu rating; Enter pro próximo
xeque puzzle p-du  # um puzzle específico
xeque dia          # puzzle do dia (o mesmo o dia inteiro): livre ou de etapa aberta de qualquer trilha
xeque stats        # rating, ofensiva, acerto por tema (pior primeiro)
xeque lista        # tudo que existe, por dificuldade
xeque rever        # últimos jogados; o número reabre a lição ou o puzzle
xeque atualizar    # baixa a versão nova do xeque e do motor (git pull)
```

Dentro da arena:

| comando | faz |
|---|---|
| `pronto` | confere a tarefa |
| `responder X` | responde uma pergunta |
| `dica` | próxima dica (puzzle deixa de contar como limpo) |
| `meta` | relê o enunciado |
| `reset` | recria a arena do zero |
| `desisto` | mostra a solução |
| `ficha [cmd]` | história, camadas e quando não usar um comando (no livre, todas; na trilha, as desbloqueadas); longa abre no `less` (q sai) e fica marcada como lida |

## Deixar pra depois

Quer ler as fichas em sequência? `xeque ficha` (ou o item 6 do menu) abre o leitor
na primeira não lida: Enter passa, `v` volta uma, `q` para e ele guarda onde você
estava (`fichas_lidas.txt`). Lição ou puzzle: `exit` **antes de tentar** não conta e
o xeque mostra o comando pra voltar (`xeque trilha n1-a`); a lição volta sozinha
na próxima `xeque trilha`/`xeque tutor`. Sair **depois** de tentar conta como
`abandonou` — senão dava pra fugir de toda derrota. `xeque rever` (item 7) reabre
qualquer um dos últimos jogados.

## Trilha nativa

Pra se virar em qualquer máquina — VM crua, PC alheio, container — sem depender
do que está instalado no seu note. Duas categorias, cada uma com seu Elo:

| categoria | PATH | começa em |
|---|---|---|
| **nativo** (`xeque trilha`) | só o que você desbloqueou, via busybox | 400 |
| **livre** (`tutor`, `puzzle`, `dia` livre) | a máquina inteira: tree, bat, nvim... | 800 |

A trilha começa com `ls mkdir touch cat` (mais os embutidos do shell: cd, pwd,
echo...). Cada etapa abre com as lições, e cada lição começa com uma linha por
**ficha** (ano + por quê) — no tutor livre também. A ficha inteira (a história do
comando, o que é POSIX, GNU ou Mac, e quando NÃO usar) trava só o desafio que usa
ela: as fichas da lição que você ainda não leu abrem antes da arena (Enter passa;
`q` volta sem jogar e a lição espera). Ficha que nenhum desafio usa não é cobrada:
`ficha NOME` abre quando der vontade. Depois vêm os puzzles. **5 puzzles diferentes
limpos entre os últimos 7 da etapa** desbloqueiam a próxima, e o PATH cresce:

andar → mexer → olhar → filtrar → achar → editar → processar → scripts → máquina → gnu

As etapas e os comandos de cada uma ficam em `configs.json` (`trilha`). O
busybox é o mesmo do roteador e do Alpine: se resolve lá, resolve em qualquer
lugar. Na camada `gnu` os comandos passam a ser os do sistema (`/usr/bin`).
Caminho absoluto (`/usr/bin/tree`) ainda funciona — o PATH é treino, não cadeado.

## Trilha sistema

A trilha nativa ensina o shell; esta ensina **a máquina**: o que é Linux, o que
cada pasta guarda desde o `/`, processos, usuários, pacotes, logs, serviços, boot,
rede e segurança. Vale pro Fedora e pro Mint — onde os dois diferem, a ficha diz.

Aqui o shell vê **a máquina inteira de verdade** (`/etc`, `/proc`, `journalctl`,
`systemctl`), mas só escreve dentro da arena. Quem garante é o **landlock**, do
próprio kernel (5.13+, sem root): tentar escrever na sua casa dá "Permissão negada",
e o `sudo` nem roda. A casa de verdade fica em `$XEQUE_CASA`, só leitura.

Três tipos de puzzle: **investigar** (pergunta sobre a sua máquina; a resposta é
conferida na hora, então vale em qualquer PC), **fazer** e **arrumar** (na arena).
Elo próprio (começa em 400); **4 puzzles diferentes limpos entre os últimos 6**
abrem a próxima etapa:

camadas → processos → uma árvore → tudo é arquivo → usuários e permissões →
achar programas → sua casa → pacotes → /var e logs → serviços → kernel e hardware →
boot → rede → segurança → não perder nada

As etapas que ainda não têm conteúdo avisam "em construção". Kernel sem landlock:
`xeque sistema --sem-trava` roda sem a trava (por sua conta).

## Trilha LaTeX

Pra escrever trabalho, relatório e TCC em LaTeX aprendendo do jeito do xeque: a arena
tem um `main.tex` (pela metade ou quebrado) e um `objetivo.pdf`, o que tem que sair.
Você edita (`code main.tex`, `vi`, o que for) e o xeque confere compilando de verdade:
se compila, se o texto está no PDF e se foi do jeito certo (`\section`, e não negrito
feito à mão). Elo próprio (começa em 400); **4 puzzles diferentes limpos entre os
últimos 6** abrem a próxima etapa:

esqueleto → texto → matemática → tabelas → figuras e referências → bibliografia →
documento grande (ABNT) → sob medida

Na arena, além dos de sempre:

| comando | faz |
|---|---|
| `compilar` | compila agora: ✓ ou o primeiro erro com o número da linha (não gasta tentativa) |
| `ver` | abre o `objetivo.pdf` e o seu `main.pdf` (papers/evince recarregam a cada `compilar`) |
| `code main.tex` | abre no VS Code com a sua config |

Precisa do TeX Live e do poppler, que o instalador **não** põe (é grande). Sem eles a
trilha some e o menu (1 trilhas → 3 latex) diz o comando:
Fedora `sudo dnf install latexmk texlive-scheme-medium poppler-utils`;
Mint/Ubuntu `sudo apt install latexmk texlive-latex-extra texlive-lang-portuguese poppler-utils`.

## Rating

Elo, como no chess.com, separado por categoria (livre começa em 800, as trilhas em 400). Cada puzzle dá uma **nota** de 0 a 1:

| como terminou | nota |
|---|---|
| **limpo** (de primeira, sem dica) | 1 |
| resolveu com ajuda | 1 − 0,25 por dica − 0,15 por erro (mínimo 0,3) |
| desistiu / saiu depois de tentar | 0 |

Ajuda do Claude no meio conta como uma dica. Se a nota passa do que o Elo esperava
pra você naquele puzzle, você sobe: um puzzle difícil resolvido com 1 dica ainda
rende pontos, enquanto um fácil resolvido com ajuda tira alguns. Sair sem tentar
nada não conta. Os 10 primeiros puzzles valem em dobro (K=64), pra achar seu nível rápido.
Repetir um puzzle que você já resolveu (ou cuja solução viu no `desisto`) é assimétrico:
**acertar vale 20%** (lembrar a resposta não é subir de nível) e **errar custa 150%**
(você já devia saber). Abandonar não conta como visto.
Pesos em `configs.json`; mudou → `xeque recalcular` refaz o histórico (guarda `.bak`).

Depois de cada puzzle aparecem **seus comandos** e a **solução de referência** —
a parte que mais ensina é comparar as duas.

## Segurança

Na arena, `HOME` aponta pra própria arena: `cd`, `~` e `rm -rf ~/...` ficam presos
lá. Caminho absoluto (`/home/voce/...`) ainda escapa — é um bash real.

## Arquivos

- `licoes.md` / `puzzles.md` — o conteúdo do livre, em markdown legível (dá pra escrever os seus)
- `nativo.md` / `fichas.md` — a trilha (itens com `> etapa: N`) e as fichas dos comandos
- `sistema.md` / `fichas_sistema.md` — a trilha sistema e as fichas de pasta e de conceito
- `configs.json` — rating inicial, K, janela de escolha, etapas da trilha
- `pessoal/` — fora do git, tudo seu:
  - `historico.csv` — append-only, uma linha por tentativa (só o `recalcular` regrava os ratings)
  - `tentativas.jsonl` — os comandos de cada tentativa, pro tutor do Claude comentar (skill `tutor`)
  - `atual.json` — existe só enquanto tem puzzle aberto; é assim que o Claude sabe onde você está
  - `shell_hist` / `shell_hist_nativo` — os comandos de todos os puzzles (um por categoria): a `↑` e o `Ctrl+R` acham o que você fez antes
  - `fichas_lidas.txt` — append-only, uma ficha por linha: o leitor retoma da primeira que falta
  - `configs.json` — (opcional) vai por cima do configs.json: tema, ajustes seus
  - `tema/` — (opcional) seus itens com o mesmo id dos do base
- `SetXeque.sh` — instalador; `chaves/matheus.pub` é a chave que o acesso remoto autoriza
- `xeque_test.sh` — teste isolado em /tmp

## O motor: dojo

A arena, o check, as dicas, o Elo, as fichas e as trilhas são o
[dojo](https://github.com/Robin-Ud/dojo), num repo à parte, que também roda outras
"culturas" de estudo (Python, Rust, C…). O xeque é a cultura do terminal. `dojo` lista as
culturas instaladas.
