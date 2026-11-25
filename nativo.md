# Trilha nativa

Formato igual ao de `licoes.md`/`puzzles.md`, mais `> etapa: N`. Sem rating = lição
(roda na ordem do arquivo, antes dos puzzles da etapa); com rating = puzzle.
O PATH da arena só tem os comandos das etapas 1..N (configs.json → `trilha`), via
busybox. O `validar` roda cada solução com o PATH da etapa do item: se ela usar
um comando que ainda não foi desbloqueado, falha.

## n1-a · Sua caixa de ferramentas
> etapa: 1
> fichas: posix, busybox, ls

Aqui o shell é o bash de sempre, mas o **PATH** está quase vazio. PATH é a
lista de pastas onde o shell procura um comando quando você digita o nome dele.
O que não está lá dá `command not found` — igual numa VM crua.

Comando é de dois tipos:

  $ type cd        embutido (builtin): faz parte do próprio shell, existe sempre
  $ type -a ls     tudo que responde pelo nome ls: um apelido e um programa
  $ echo $PATH     onde o shell procura
  $ ls --help      aqui não tem man: todo comando explica as flags com --help

Apelido (alias) é um atalho de texto: `ls` vira `ls --color=auto` antes de rodar.
Quase toda distro já vem com esse no `.bashrc`. O programa de verdade é um
arquivo numa pasta do PATH — e é ele que importa numa máquina alheia.

Embutidos que você já tem: `cd`, `pwd`, `echo`, `printf`, `type`, `test`.
O resto vem por etapa. `ficha` lista as histórias; `ficha ls` mostra uma.

MISSÃO: liste com detalhes (`-l`) a pasta do seu PATH e descubra **pra onde
aponta** o `ls` que você está usando. Responda o nome do programa (sem a pasta).

> dica: no `ls -l`, uma seta `->` no fim da linha quer dizer que aquele nome é um atalho pra outro arquivo
> dica: aqui o PATH é uma pasta só, então dá pra passar ele direto pro ls com o $ na frente
> solucao: ls -l $PATH
> solucao: responder busybox

```setup
mkdir -p notas
```

```check
resp_arquivo busybox
```

## n1-b · Andar sem tree
> etapa: 1
> fichas: ls, cd, pwd

O `tree` não existe aqui, nem na maioria das VMs. O substituto nativo é o `ls -R`:

  $ ls -R          lista tudo, pasta por pasta (cada pasta vira um título com : no fim)
  $ ls -a          inclui os ocultos (nomes que começam com .)
  $ ls -l          detalhes: permissão, dono, tamanho, data
  $ ls -F          marca pasta com / (útil quando não tem cor)
  $ cd -           volta pra pasta anterior
  $ cd             volta pra casa (~)
  $ pwd            diz onde você está agora (o caminho inteiro)

Tab completa nomes, `..` sobe um nível, caminho que começa com `/` é absoluto.

MISSÃO: em algum lugar dentro de `faculdade/` tem um arquivo `gabarito.txt`. Ache
com o `ls -R`, **entre na pasta dele** e digite `pronto` lá.

> dica: o ls -R imprime o caminho de cada pasta (terminado em :) e embaixo o que tem nela
> dica: achou? o caminho do título serve pro cd, sem os : do fim
> solucao: ls -R faculdade
> solucao: cd faculdade/2024/fisica/lista2

```setup
mkdir -p faculdade/{2024,2025}/{calculo,fisica}/lista{1,2,3}
echo "1a 2c 3b 4d" > faculdade/2024/fisica/lista2/gabarito.txt
echo "prova 12/10" > faculdade/2025/calculo/lista1/prova.txt
echo "entrega 03/03" > faculdade/2024/calculo/lista3/entrega.txt
```

```check
em faculdade/2024/fisica/lista2
```

## n1-c · Criar coisas
> etapa: 1
> fichas: mkdir, touch, cat, redir, echo

  $ mkdir -p a/b/c          cria a pasta e as mães que faltarem
  $ touch nota.txt          cria arquivo vazio (se existe, só atualiza a data)
  $ echo "texto" > a.txt    escreve num arquivo — APAGA o que tinha
  $ echo "mais" >> a.txt    acrescenta no fim
  $ cat a.txt               mostra o conteúdo

`>` e `>>` não são programas: quem redireciona é o shell, então funcionam em
qualquer lugar. As chaves também são do shell, que expande antes de rodar:

  $ echo t{1,2,3}           vira: t1 t2 t3
  $ echo t{1..5}            vira: t1 t2 t3 t4 t5
  $ mkdir -p x/{a,b}/{c,d}  4 pastas de uma vez

(Chaves são do bash, zsh e ksh — o `sh` puro do POSIX não expande.)

MISSÃO: crie `agenda/2025/provas.txt` contendo exatamente estas duas linhas:

    calculo 12/10
    fisica 20/10

> dica: primeiro a pasta (com as mães), depois o arquivo
> dica: a primeira linha com >, a segunda com >> — com > de novo você apagaria a primeira
> solucao: mkdir -p agenda/2025
> solucao: echo "calculo 12/10" > agenda/2025/provas.txt
> solucao: echo "fisica 20/10" >> agenda/2025/provas.txt

```setup
mkdir -p notas
```

```check
existe agenda/2025/provas.txt
[ "$(cat agenda/2025/provas.txt)" = "$(printf 'calculo 12/10\nfisica 20/10')" ] \
  || falha "o provas.txt não tem exatamente as duas linhas (cat pra conferir)"
```

## n1-p1 · 300 · Achados e perdidos
> etapa: 1

Em qual **sala** está o arquivo `achados.txt`, dentro de `predio/`?
Responda o nome da pasta da sala.

> tags: ls
> dica: o ls tem uma flag que entra em todas as subpastas
> dica: procure o nome do arquivo e olhe o título (terminado em :) acima dele
> solucao: ls -R predio
> solucao: responder sala_6

```setup
mkdir -p predio/bloco_a/sala_{1,2,3,4} predio/bloco_b/sala_{5,6,7,8}
echo "guarda-chuva preto, garrafa azul" > predio/bloco_b/sala_6/achados.txt
echo "projetor ok" > predio/bloco_a/sala_2/equipamentos.txt
echo "limpeza: terça" > predio/bloco_b/sala_8/avisos.txt
```

```check
resp_arquivo sala_6
```

## n1-p2 · 350 · O que está escondido
> etapa: 1

Quantos itens **ocultos** (arquivos ou pastas) tem direto dentro de `config/`?

> tags: ls, ocultos
> dica: o ls sozinho esconde tudo que começa com ponto
> dica: o -a mostra também o . e o .. (que não contam); a versão maiúscula da flag já tira os dois
> solucao: ls -A config
> solucao: responder 4

```setup
mkdir -p config/.cache config/temas
echo "rede=Casa" > config/.wifi
echo "escuro" > config/.tema
echo "ctrl+t" > config/.atalhos
echo "ok" > config/leiame.txt
```

```check
resp "$(ls -A "$ORIG/config" | grep -c '^\.')"
```

## n1-p3 · 400 · A senha da biblioteca
> etapa: 1

A senha do wifi da biblioteca está escrita num arquivo oculto, dentro de alguma
pasta oculta em `~`. Qual é a senha?

> tags: ls, ocultos, cat
> dica: o ls -R não entra em pasta oculta sozinho: junte ele com a flag dos ocultos
> dica: achou o arquivo? o cat mostra o que tem dentro
> solucao: ls -aR
> solucao: cat .config/rede/.wifi_biblioteca
> solucao: responder livro2026

```setup
mkdir -p .config/rede .config/tema documentos
printf 'rede=Biblioteca\nsenha=livro2026\n' > .config/rede/.wifi_biblioteca
printf 'rede=Casa\n' > .config/rede/casa.conf
echo "cor=verde" > .config/tema/atual
echo "lembrar: trocar senha" > documentos/todo.txt
```

```check
resp livro2026
```

## n1-p4 · 400 · Mais um dia no diário
> etapa: 1

O `diario.txt` já tem dois dias anotados. Acrescente a linha `dia 3 mercado`
**no fim**, sem apagar nada do que já tem.

> tags: redirect
> dica: um sinal de > sozinho reescreve o arquivo inteiro
> dica: o echo escreve a linha; o redirecionamento duplo acrescenta no fim
> solucao: echo "dia 3 mercado" >> diario.txt

```setup
printf 'dia 1 mudança\ndia 2 faxina\n' > diario.txt
```

```check
existe diario.txt
[ "$(cat diario.txt)" = "$(printf 'dia 1 mudança\ndia 2 faxina\ndia 3 mercado')" ] \
  || falha "diario.txt devia ter os dois dias de antes e o dia 3 no fim (cat pra conferir)"
```

## n1-p5 · 450 · Pastas do semestre
> etapa: 1

Crie dentro de `semestre/` uma pasta pra cada matéria (`calculo`, `fisica`, `quimica`)
e, dentro de **cada** matéria, as pastas `provas` e `listas`.

**Regra:** um comando só, **sem loop** e sem digitar nenhum nome de pasta duas vezes.

> tags: mkdir, chaves
> dica: o mkdir cria várias pastas de uma vez, e uma flag cria as mães que faltam
> dica: o shell transforma uma lista entre chaves em várias palavras, e dá pra usar duas listas no mesmo caminho
> solucao: mkdir -p semestre/{calculo,fisica,quimica}/{provas,listas}

```setup
mkdir -p notas
```

```check
for c in calculo fisica quimica; do
  for s in provas listas; do [ -d "semestre/$c/$s" ] || falha "falta semestre/$c/$s"; done
done
usou '{'
```

## n1-p6 · 500 · Listas entregues
> etapa: 1

Dentro de `listas/`, crie os arquivos vazios `l1.ok`, `l2.ok`... até `l8.ok`.

**Regra:** um comando só, sem loop e sem digitar os oito nomes.

> tags: touch, chaves
> dica: o touch cria vários arquivos de uma vez, um por argumento
> dica: as chaves também geram sequência de números, com dois pontos entre o começo e o fim
> solucao: touch listas/l{1..8}.ok

```setup
mkdir -p listas
```

```check
for i in 1 2 3 4 5 6 7 8; do
  [ -f "listas/l$i.ok" ] || falha "falta listas/l$i.ok"
  [ -s "listas/l$i.ok" ] && falha "listas/l$i.ok devia estar vazio"
done
[ "$(ls listas | wc -l)" = 8 ] || falha "listas/ tem coisa a mais além dos 8"
usou '{'
```

## n1-p7 · 550 · O relatório mais novo
> etapa: 1

Qual arquivo de `relatorios/` foi **modificado por último**?

> tags: ls
> dica: o ls ordena por nome, mas tem flag pra ordenar por data
> dica: com -l junto você vê as datas e confere
> solucao: ls -lt relatorios
> solucao: responder visita_tecnica.txt

```setup
mkdir -p relatorios
for f in abril.txt zebra_final.txt estagio.txt visita_tecnica.txt laboratorio.txt; do echo x > relatorios/$f; done
quando '2025-04-30 10:00' relatorios/abril.txt
quando '2025-06-01 09:00' relatorios/zebra_final.txt
quando '2025-08-15 16:20' relatorios/estagio.txt
quando '2025-09-02 08:45' relatorios/visita_tecnica.txt
quando '2025-07-10 11:00' relatorios/laboratorio.txt
```

```check
resp_arquivo visita_tecnica.txt
```

## n1-p8 · 600 · Juntando o relatório
> etapa: 1

O relatório veio picado em `parte1.txt`, `parte2.txt` e `parte3.txt`. Junte os
três, **nessa ordem**, num arquivo `relatorio.txt`. As partes ficam como estão.

> tags: cat, redirect
> dica: o nome cat vem de concatenate: juntar
> dica: ele aceita vários arquivos e escreve um atrás do outro; falta mandar a saída pro arquivo novo
> solucao: cat parte1.txt parte2.txt parte3.txt > relatorio.txt

```setup
printf 'RELATÓRIO DA VIAGEM DE CAMPO 2025\nTurma de Geografia\n' > parte1.txt
printf '\nônibus: R$ 1.200\nhotel: R$ 3.400\n' > parte2.txt
printf '\nobs: choveu no segundo dia\n' > parte3.txt
```

```check
existe relatorio.txt
cat "$ORIG/parte1.txt" "$ORIG/parte2.txt" "$ORIG/parte3.txt" | cmp -s - relatorio.txt \
  || falha "relatorio.txt não é parte1 + parte2 + parte3, nessa ordem"
intacto parte1.txt parte2.txt parte3.txt
```

## n1-p9 · 650 · O mais pesado
> etapa: 1

Qual é o **maior** arquivo direto em `Downloads/`, **contando os ocultos**?

> tags: ls, ocultos
> dica: o ls tem flag pra ordenar por tamanho e flag pra mostrar ocultos — dá pra juntar as duas
> dica: com -l você vê os tamanhos e confere quem ficou no topo
> solucao: ls -lAS Downloads
> solucao: responder .video_viagem.mp4

```setup
mkdir -p Downloads
bytes Downloads/filme.mkv 3000000
bytes Downloads/.video_viagem.mp4 4500000
bytes Downloads/planilha.xlsx 80000
bytes Downloads/.cache_miniaturas 20000
bytes Downloads/manual.pdf 900000
```

```check
resp_arquivo .video_viagem.mp4
```

## n1-p10 · 700 · Nomes com espaço
> etapa: 1

Crie a pasta `trabalho em grupo` e, dentro dela, o arquivo vazio `notas 2025.txt`
— com os espaços, exatamente assim.

> tags: aspas, mkdir, touch
> dica: pro shell, espaço separa argumentos: sem cuidado, isso vira três pastas
> dica: aspas em volta transformam o nome inteiro num argumento só
> solucao: mkdir "trabalho em grupo"
> solucao: touch "trabalho em grupo/notas 2025.txt"

```setup
mkdir -p notas
```

```check
for p in trabalho em grupo; do
  [ -e "$p" ] && falha "apareceu '$p' sozinho: o espaço separou o nome em pedaços (rm -r ele e tente de novo)"
done
[ -d "trabalho em grupo" ] || falha "falta a pasta 'trabalho em grupo'"
[ -f "trabalho em grupo/notas 2025.txt" ] || falha "falta 'notas 2025.txt' dentro dela"
```

## n2-a · Copiar e mover
> etapa: 2
> fichas: cp, mv

  $ cp a.txt b.txt          copia (se b.txt existe, é sobrescrito SEM perguntar)
  $ cp a.txt pasta/         copia pra dentro da pasta, com o mesmo nome
  $ cp -R fotos fotos_bak   copia a pasta inteira (R = recursivo)
  $ mv velho.txt novo.txt   renomeia
  $ mv *.pdf papers/        move vários pra dentro de uma pasta
  $ cp -i ... / mv -i ...   pergunta antes de sobrescrever

No Unix não existe "renomear" à parte: é mover pro mesmo lugar com outro nome.

MISSÃO: faça um backup da pasta `dados/` chamado `dados_2025` e depois renomeie
`notas.txt` para `notas_antigas.txt`.

> dica: copiar pasta precisa da flag recursiva
> dica: renomear é o mv do nome velho pro nome novo
> solucao: cp -R dados dados_2025
> solucao: mv notas.txt notas_antigas.txt

```setup
mkdir -p dados/brutos
printf 'aluno,nota\nAna,8\nBia,9\n' > dados/notas.csv
echo "leitura 1" > dados/brutos/sensor.txt
echo "comprar cartucho" > notas.txt
```

```check
[ -d dados_2025 ] || falha "falta a pasta dados_2025"
diff -r "$ORIG/dados" dados_2025 >/dev/null || falha "dados_2025 não é cópia completa de dados/"
intacto dados
existe notas_antigas.txt
sumiu notas.txt
```

## n2-b · Apagar sem medo
> etapa: 2
> fichas: rm, glob, rmdir

Não existe lixeira no terminal. Três hábitos salvam:

  $ echo rm *.tmp     ENSAIA: mostra no que o * vai virar, sem apagar nada
  $ rm -i arquivo     pergunta antes de cada um
  $ rmdir pasta       só apaga pasta VAZIA — o jeito seguro
  $ rm -r pasta       apaga a pasta e tudo dentro (sem volta)

Quem troca o `*` pelos nomes é o **shell**, antes do rm rodar: o rm nem vê o
asterisco. Por isso o `echo` mostra exatamente o que seria apagado.

MISSÃO: em `projeto/` tem vários `.tmp` misturados com o trabalho. Apague todos
os `.tmp` que estão direto em `projeto/` — e nada mais. Ensaie antes.

> dica: o mesmo comando com echo na frente mostra a lista sem apagar
> dica: o asterisco casa qualquer começo de nome; o .tmp fixa o final
> solucao: echo rm projeto/*.tmp
> solucao: rm projeto/*.tmp

```setup
mkdir -p projeto/figuras
for f in a b c d; do echo lixo > projeto/$f.tmp; done
echo "texto" > projeto/capitulo1.md
echo "texto" > projeto/capitulo2.md
echo "tmp de verdade" > projeto/figuras/grafico.tmp
echo "x" > projeto/tmp_notas.txt
```

```check
nenhum 'projeto/*.tmp'
intacto_exceto '^\./projeto/[^/]*\.tmp$'
```

## n2-c · Atalhos
> etapa: 2
> fichas: ln

  $ ln -s faculdade/2025 atual  cria 'atual' apontando pra faculdade/2025 (symlink)
  $ ls -l                       mostra: atual -> faculdade/2025
  $ ln a.txt b.txt            hard link: b.txt vira OUTRO NOME do mesmo arquivo

Symlink é um bilhete com um caminho escrito: se o alvo some, ele quebra. Hard
link é o mesmo arquivo com dois nomes: apagar um não apaga o outro.
Você já usa symlinks nesta trilha: o seu PATH é feito deles (`ls -l $PATH`).

MISSÃO: crie em `~` um atalho (symlink) chamado `hoje` que leve pra
`faculdade/2025/calculo`. Teste com `cd hoje` antes do pronto.

> dica: a flag -s faz symlink; sem ela é hard link (que não funciona com pasta)
> dica: a ordem é a mesma do cp: primeiro o que já existe, depois o nome novo
> solucao: ln -s faculdade/2025/calculo hoje

```setup
mkdir -p faculdade/{2024,2025}/{calculo,fisica}
echo "prova 12/10" > faculdade/2025/calculo/prova.txt
```

```check
[ -L hoje ] || falha "hoje não é um symlink"
[ hoje -ef faculdade/2025/calculo ] || falha "hoje não leva pra faculdade/2025/calculo"
```

## n2-p1 · 450 · Relatório final
> etapa: 2

Renomeie `relatorio final.txt` para `relatorio_final.txt`.

> tags: mv, aspas
> dica: renomear é mover pro mesmo lugar com outro nome
> dica: o nome antigo tem espaço: proteja com aspas, ou com \ antes do espaço
> solucao: mv "relatorio final.txt" relatorio_final.txt

```setup
printf 'semestre 2025\nmédia 7,8\n' > "relatorio final.txt"
echo "rascunho" > rascunho.txt
```

```check
existe relatorio_final.txt
sumiu "relatorio final.txt"
cmp -s "$ORIG/relatorio final.txt" relatorio_final.txt || falha "o conteúdo mudou"
```

## n2-p2 · 500 · Fotos no lugar
> etapa: 2

Mova todas as fotos `.jpg` que estão em `Downloads/` para a pasta `fotos/`.
O resto de `Downloads/` fica onde está.

> tags: mv, glob
> dica: o mv aceita vários arquivos e, no fim, a pasta de destino
> dica: um asterisco seguido da extensão casa todas as fotos
> solucao: ls Downloads
> solucao: mv Downloads/*.jpg fotos/

```setup
mkdir -p Downloads fotos
for i in 1 2 3 4 5; do echo jpg > Downloads/IMG_00$i.jpg; done
echo pdf > Downloads/artigo.pdf
echo jpg > Downloads/capa.jpeg
echo x > Downloads/jpg_lista.txt
```

```check
nenhum 'Downloads/*.jpg'
for f in "$ORIG"/Downloads/*.jpg; do
  b=$(basename "$f"); cmp -s "$f" "fotos/$b" || falha "fotos/$b não chegou"
done
intacto_exceto '\.jpg$'
```

## n2-p3 · 550 · Rabos de editor
> etapa: 2

Alguns editores deixam cópias de segurança com um `~` no fim do nome
(`calculo.txt~`). Apague todas elas de `notas/` sem tocar em mais nada.

> tags: rm, glob
> dica: ensaie com echo na frente antes de apagar
> dica: o asterisco casa o começo; o caractere do fim vem logo depois dele
> solucao: echo rm notas/*~
> solucao: rm notas/*~

```setup
mkdir -p notas
for f in calculo fisica quimica; do echo "$f" > notas/$f.txt; echo "velho" > "notas/$f.txt~"; done
echo "~ no meio" > "notas/a~b.txt"
```

```check
nenhum 'notas/*~'
intacto_exceto '~$'
```

## n2-p4 · 600 · Só as vazias
> etapa: 2

Dentro de `velho/` tem quatro pastas. Apague as que estão **vazias** e só elas.

> tags: rmdir
> dica: tem um comando que só apaga pasta vazia e recusa as outras
> dica: pode mandar todas de uma vez: as cheias dão erro e ficam
> solucao: ls -R velho
> solucao: rmdir velho/*

```setup
mkdir -p velho/a velho/b velho/c velho/d
echo "importante" > velho/b/nota.txt
echo "foto" > velho/d/foto.jpg
```

```check
sumiu velho/a
sumiu velho/c
intacto velho/b velho/d
```

## n2-p5 · 650 · Atalho pro ano
> etapa: 2

Crie `~/atual` como symlink para `faculdade/2025` e, **entrando pelo atalho**, crie
lá dentro a pasta `provas`.

> tags: ln
> dica: ln com a flag de symlink; primeiro o que já existe, depois o nome novo
> dica: o atalho funciona como a pasta: dá pra usar ele no caminho do mkdir
> solucao: ln -s faculdade/2025 atual
> solucao: mkdir atual/provas

```setup
mkdir -p faculdade/2024 faculdade/2025/listas
```

```check
[ -L atual ] || falha "atual não é symlink"
[ atual -ef faculdade/2025 ] || falha "atual não leva pra faculdade/2025"
[ -d faculdade/2025/provas ] || falha "falta faculdade/2025/provas"
```

## n2-p6 · 700 · Potes trocados
> etapa: 2

Os arquivos `pote_acucar.txt` e `pote_sal.txt` estão com os nomes
trocados: um tem o conteúdo do outro. Destroque. No fim, só esses dois arquivos.

> tags: mv
> dica: com dois nomes só, um sobrescreve o outro: precisa de um terceiro lugar no meio
> dica: três mv — um nome temporário segura o primeiro enquanto você move o segundo
> solucao: mv pote_acucar.txt tmp
> solucao: mv pote_sal.txt pote_acucar.txt
> solucao: mv tmp pote_sal.txt

```setup
printf 'conteúdo: sal\nmarca: Cisne\n' > pote_acucar.txt
printf 'conteúdo: açúcar\nmarca: União\n' > pote_sal.txt
```

```check
cmp -s "$ORIG/pote_sal.txt" pote_acucar.txt || falha "pote_acucar.txt ainda não tem o conteúdo do açúcar"
cmp -s "$ORIG/pote_acucar.txt" pote_sal.txt || falha "pote_sal.txt ainda não tem o conteúdo do sal"
[ "$(ls -A | wc -l)" = 2 ] || falha "sobrou arquivo a mais (o temporário?)"
```

## n2-p7 · 750 · Entrega dos dados
> etapa: 2

Crie a pasta `entrega/` com uma cópia de **todos os `.csv`** que estão nas
subpastas de `projetos/` — só os csv, todos juntos, sem subpastas. O `projetos/`
fica intacto.

> tags: cp, glob
> dica: o asterisco funciona em qualquer parte do caminho, inclusive no nome da pasta
> dica: um caminho com dois asteriscos pega os csv de todas as subpastas de uma vez; falta criar a pasta antes
> solucao: ls -R projetos
> solucao: mkdir entrega
> solucao: cp projetos/*/*.csv entrega/

```setup
mkdir -p projetos/robo projetos/site projetos/app
for c in robo site app; do
  printf 'item,valor\npeca,10\n' > projetos/$c/custos_$c.csv
  echo foto > projetos/$c/foto_$c.jpg
done
printf 'data,visitas\n' > projetos/site/visitas_site.csv
```

```check
[ -d entrega ] || falha "falta a pasta entrega/"
for f in "$ORIG"/projetos/*/*.csv; do
  b=$(basename "$f"); cmp -s "$f" "entrega/$b" || falha "falta entrega/$b"
done
[ "$(ls -A entrega | wc -l)" = "$(ls "$ORIG"/projetos/*/*.csv | wc -l)" ] || falha "entrega/ tem coisa que não é csv"
intacto projetos
```

## n2-p8 · 800 · Sem gastar espaço
> etapa: 2

A `apostila.pdf` (grande) também precisa estar em `entrega/apostila.pdf`. Mas sem
ocupar o dobro do disco, e de um jeito que, **se alguém apagar a `apostila.pdf`
original, a de `entrega/` continue funcionando**.

> tags: ln
> dica: cópia ocupa o dobro; symlink quebra se o original sumir. Sobra um tipo de link
> dica: o ln sem a flag -s dá outro nome pro mesmo arquivo
> solucao: ln apostila.pdf entrega/apostila.pdf

```setup
bytes apostila.pdf 2000000
mkdir -p entrega
```

```check
existe entrega/apostila.pdf
[ -L entrega/apostila.pdf ] && falha "é symlink: se a apostila.pdf original sumir, ele quebra"
[ entrega/apostila.pdf -ef apostila.pdf ] || falha "é uma cópia: ocupa o dobro do espaço"
```

## n2-p9 · 850 · Sem perder o antigo
> etapa: 2

Mova **tudo** de `novos/` para `arquivo/`. Só que `arquivo/` já tem um
`relatorio.txt` que não pode ser perdido: o de `novos/` tem que entrar como
`relatorio_novo.txt`.

> tags: mv
> dica: o mv sobrescreve sem perguntar — resolva primeiro o arquivo que tem o nome repetido
> dica: dois passos: o relatório com nome novo, depois o resto com asterisco
> solucao: ls novos arquivo
> solucao: mv novos/relatorio.txt arquivo/relatorio_novo.txt
> solucao: mv novos/* arquivo/

```setup
mkdir -p novos arquivo
echo "relatório 2024 — NÃO APAGAR" > arquivo/relatorio.txt
echo "planilha velha" > arquivo/custos_2024.csv
echo "relatório 2025" > novos/relatorio.txt
echo "fotos" > novos/fotos.txt
echo "custos" > novos/custos_2025.csv
```

```check
cmp -s "$ORIG/arquivo/relatorio.txt" arquivo/relatorio.txt || falha "o relatorio.txt antigo foi sobrescrito"
cmp -s "$ORIG/novos/relatorio.txt" arquivo/relatorio_novo.txt || falha "falta arquivo/relatorio_novo.txt com o relatório novo"
for f in fotos.txt custos_2025.csv; do cmp -s "$ORIG/novos/$f" "arquivo/$f" || falha "arquivo/$f não chegou"; done
nenhum 'novos/*'
```

## n3-a · Começo e fim
> etapa: 3
> fichas: head, tail

  $ head arquivo          as 10 primeiras linhas
  $ head -n 3 arquivo     as 3 primeiras
  $ tail -n 3 arquivo     as 3 últimas
  $ tail -n +2 arquivo    da linha 2 até o fim (pula o cabeçalho)
  $ tail -f log.txt       fica olhando o fim enquanto o arquivo cresce (Ctrl+C sai)

Arquivo de dados costuma ser grande demais pra `cat`. Olhe as pontas primeiro.

MISSÃO: `estacao.csv` tem uma leitura por dia. Em que **data** foi a última
leitura? (a data é a primeira coluna; responda do jeito que está escrita)

> dica: a última leitura é a última linha
> dica: o irmão do head mostra o fim; diga quantas linhas você quer
> solucao: tail -n 1 estacao.csv
> solucao: responder 2025-07-19

```setup
gera_estacao estacao.csv 2025 200 7
```

```check
resp "$(tail -n 1 "$ORIG/estacao.csv" | cut -d, -f1)"
```

## n3-b · Contar e encaixar
> etapa: 3
> fichas: wc, pipe

  $ wc -l arquivo               linhas
  $ wc -w arquivo               palavras
  $ wc -c arquivo               bytes
  $ wc -l < arquivo             só o número, sem o nome do arquivo do lado
  $ tail -n +2 a.csv | wc -l    o | liga a saída de um na entrada do outro

O `|` (pipe) é do shell, como o `>`: existe em qualquer lugar. É a ideia central
do Unix — programas pequenos que se encaixam (`ficha pipe`).

MISSÃO: quantos **gastos** tem `gastos.csv`? Cada linha é um gasto,
menos a primeira, que é o cabeçalho.

> dica: o wc conta todas as linhas, inclusive o cabeçalho
> dica: dá pra descontar 1 de cabeça, ou cortar o cabeçalho antes e mandar pro wc pelo pipe
> solucao: tail -n +2 gastos.csv | wc -l
> solucao: responder 87

```setup
gera_gastos gastos.csv 87 3
```

```check
resp "$(($(wc -l < "$ORIG/gastos.csv") - 1))"
```

## n3-c · Ler sem se afogar
> etapa: 3
> fichas: less

O `cat` despeja tudo de uma vez. Pra ler com calma, use um paginador:

  $ less arquivo      espaço desce · b sobe · /texto busca · n próxima · g início · G fim · q sai
  $ less -N arquivo   com número de linha
  $ less -S a.csv     sem quebrar linha comprida (bom pra csv)
  $ more arquivo      o avô do less: só vai pra frente. É o único que o POSIX garante.

MISSÃO: o `sistema.log` tem milhares de linhas. Abra com o less, busque por
`ERRO` e responda o **horário** (HH:MM:SS) do **primeiro** erro.

> dica: dentro do less, a barra começa uma busca; Enter confirma
> dica: a busca para na primeira ocorrência a partir de onde você está; o horário é a segunda coisa da linha
> solucao: # less sistema.log  →  /ERRO  Enter
> solucao: responder 12:06:47

```setup
awk 'BEGIN{ t=6*3600
  for(i=1;i<=3000;i++){ t+=7+(i*13)%11; h=int(t/3600); m=int(t%3600/60); s=t%60
    if(i==1834) msg="ERRO sensor de temperatura sem resposta"
    else if(i==2411) msg="ERRO falha ao gravar leitura"
    else msg="INFO leitura ok sala " (1+i%8)
    printf "2025-10-17 %02d:%02d:%02d %s\n", h,m,s,msg }}' > sistema.log
```

```check
resp "$(grep -m1 ERRO "$ORIG/sistema.log" | cut -d' ' -f2)"
```

## n3-p1 · 550 · As colunas
> etapa: 3

Qual é o nome da **quarta coluna** de `gastos.csv`?

> tags: head
> dica: os nomes das colunas ficam na primeira linha
> dica: o head mostra o começo; diga a ele quantas linhas quer
> solucao: head -n 1 gastos.csv
> solucao: responder valor

```setup
gera_gastos gastos.csv 300 5
```

```check
resp "$(head -n 1 "$ORIG/gastos.csv" | cut -d, -f4)"
```

## n3-p2 · 600 · Chuva do primeiro dia
> etapa: 3

Quanto choveu (última coluna, em mm) no **primeiro dia** registrado em `estacao.csv`?

> tags: head
> dica: a primeira linha é o cabeçalho; o primeiro dia vem logo depois
> dica: pegue as primeiras linhas com o head e leia a coluna do fim
> solucao: head -n 2 estacao.csv
> solucao: responder 7.3

```setup
gera_estacao estacao.csv 2025 150 9
```

```check
resp_num "$(sed -n 2p "$ORIG/estacao.csv" | cut -d, -f4)"
```

## n3-p3 · 650 · Tamanho do resumo
> etapa: 3

Quantas **palavras** tem o `resumo.txt`?

> tags: wc
> dica: o wc conta mais coisa além de linhas
> dica: tem flag pra palavras (a inicial em inglês)
> solucao: wc -w resumo.txt
> solucao: responder 58

```setup
arq resumo.txt <<'EOF'
O consumo de energia elétrica em moradias estudantis cresce no verão,
quando ventiladores e chuveiros ficam ligados por mais tempo. Este
trabalho mediu o consumo de doze repúblicas de uma cidade do interior
entre 2023 e 2025. A troca de lâmpadas e o uso de timer no chuveiro
reduziram a conta de luz em 18% no segundo ano.
EOF
```

```check
resp "$(wc -w < "$ORIG/resumo.txt")"
```

## n3-p4 · 700 · A linha 42
> etapa: 3

O que está escrito na **linha 42** de `diario.txt`? Responda a linha inteira.

> tags: head, tail, pipe
> dica: o head pega até a linha 42; dessas, você só quer a última
> dica: encaixe os dois com um pipe
> solucao: head -n 42 diario.txt | tail -n 1
> solucao: responder dia 39: garoa de manhã no bloco 4

```setup
{ echo "# diário — 2025"; echo "# república da rua 7"; echo "# um registro por dia"
  awk 'BEGIN{ split("chuva fraca|sol forte|vento sul|garoa de manhã|nublado|calor seco|chuva forte|neblina",c,"|")
    split("bloco 1|bloco 2|bloco 3|bloco 4|biblioteca|bandejão",l,"|")
    for(d=1;d<=90;d++) printf "dia %d: %s no %s\n", d, c[1+(d*5)%8], l[1+(d*7)%6] }'; } > diario.txt
```

```check
resp "$(sed -n 42p "$ORIG/diario.txt")"
```

## n3-p5 · 750 · As últimas do log
> etapa: 3

Salve as **5 últimas linhas** de `registro.log` num arquivo `ultimas.log`.
O `registro.log` fica intacto.

> tags: tail, redirect
> dica: o tail pega o fim; diga quantas linhas
> dica: a saída vai pro arquivo novo com o redirecionamento simples
> solucao: tail -n 5 registro.log > ultimas.log

```setup
awk 'BEGIN{ for(i=1;i<=120;i++) printf "2025-10-%02d 0%d:00 leitura %d ok\n", 1+int(i/8), i%8, i }' > registro.log
```

```check
existe ultimas.log
tail -n 5 "$ORIG/registro.log" | cmp -s - ultimas.log || falha "ultimas.log não tem exatamente as 5 últimas linhas"
intacto registro.log
```

## n3-p6 · 800 · Sem o cabeçalho
> etapa: 3

Crie `dados.csv`: igual a `estacao.csv`, mas **sem a linha de cabeçalho**.

> tags: tail, redirect
> dica: você quer da segunda linha até o fim
> dica: o tail aceita um + antes do número: aí ele conta a partir do começo
> solucao: tail -n +2 estacao.csv > dados.csv

```setup
gera_estacao estacao.csv 2025 60 9
```

```check
existe dados.csv
tail -n +2 "$ORIG/estacao.csv" | cmp -s - dados.csv || falha "dados.csv devia ser o estacao.csv sem a primeira linha, e mais nada"
intacto estacao.csv
```

## n3-p7 · 850 · O campeão de linhas
> etapa: 3

Dos arquivos em `relatorios/`, qual tem **mais linhas**?

> tags: wc, glob
> dica: o wc aceita vários arquivos de uma vez e mostra um número pra cada
> dica: wc -l com o asterisco; ignore a linha do total
> solucao: wc -l relatorios/*
> solucao: responder calculo.txt

```setup
mkdir -p relatorios
awk 'BEGIN{ for(i=1;i<=40;i++) print "linha " i }' > relatorios/fisica.txt
awk 'BEGIN{ for(i=1;i<=73;i++) print "linha " i }' > relatorios/calculo.txt
awk 'BEGIN{ for(i=1;i<=12;i++) print "linha muito comprida com bastante texto pra parecer o maior arquivo " i }' > relatorios/quimica.txt
awk 'BEGIN{ for(i=1;i<=55;i++) print "linha " i }' > relatorios/historia.txt
```

```check
resp_arquivo calculo.txt
```

## n3-p8 · 900 · Uma semana de janeiro
> etapa: 3

Crie `semana.csv` com o **cabeçalho** de `estacao.csv` seguido das leituras de
**10 a 16 de janeiro** (7 dias). O arquivo começa em 1º de janeiro.

> tags: head, tail, pipe, redirect
> dica: são dois pedaços: o cabeçalho, e depois um recorte do meio. O segundo entra com >>
> dica: com o cabeçalho na linha 1, o dia 10 está na linha 11. Pegue até a linha do dia 16 e, dessas, as últimas 7
> solucao: head -n 3 estacao.csv
> solucao: head -n 1 estacao.csv > semana.csv
> solucao: head -n 17 estacao.csv | tail -n 7 >> semana.csv

```setup
gera_estacao estacao.csv 2025 90 12
```

```check
existe semana.csv
{ sed -n 1p "$ORIG/estacao.csv"; sed -n 11,17p "$ORIG/estacao.csv"; } | cmp -s - semana.csv \
  || falha "semana.csv devia ter o cabeçalho e as linhas de 2025-01-10 a 2025-01-16, e mais nada"
```

## n3-p9 · 950 · A leitura fantasma
> etapa: 3

O `leituras.txt` tem **uma leitura por linha**. Quantas leituras tem?

> tags: wc, cat
> dica: confira o número do wc com o que você vê no fim do arquivo
> dica: o wc -l conta quebras de linha, não linhas — e a última linha pode não ter quebra
> solucao: wc -l leituras.txt
> solucao: tail -n 3 leituras.txt
> solucao: responder 12

```setup
printf '23.1\n22.8\n24.0\n25.3\n24.9\n23.7\n22.2\n21.9\n23.4\n24.6\n25.0\n24.4' > leituras.txt
```

```check
resp 12
```

## n4-a · Achar a linha
> etapa: 4
> fichas: grep

O `grep` mostra só as linhas que casam com um padrão:

  $ grep ERRO sistema.log        as linhas com ERRO
  $ grep -i erro sistema.log     sem ligar pra maiúscula e minúscula
  $ grep -v INFO sistema.log     as linhas SEM INFO (inverte)
  $ grep -c ERRO sistema.log     só quantas linhas casaram
  $ grep -n ERRO sistema.log     com o número da linha na frente

Coloque o padrão entre aspas simples quando ele tiver espaço ou símbolo: `grep 'sala 3' log`.

MISSÃO: quantas linhas do `sistema.log` são **avisos** (`AVISO`)?

> dica: você não precisa ver as linhas, só saber quantas são
> dica: o grep tem uma flag que conta (a inicial em inglês)
> solucao: grep AVISO sistema.log | head -n 3
> solucao: responder "$(grep -c AVISO sistema.log)"

```setup
awkr 'BEGIN{ semente(4); t=6*3600
  for(i=1;i<=900;i++){ t+=5+int(rnd()*20); h=int(t/3600)%24; m=int(t%3600/60); s=t%60
    r=rnd(); if(r<0.03) msg="ERRO leitura perdida na sala " (1+int(rnd()*8))
    else if(r<0.12) msg="AVISO bateria fraca no sensor " (1+int(rnd()*8))
    else msg="INFO leitura ok sala " (1+int(rnd()*8))
    printf "2025-10-17 %02d:%02d:%02d %s\n", h,m,s,msg }}' > sistema.log
```

```check
resp "$(grep -c AVISO "$ORIG/sistema.log")"
```

## n4-b · Colunas e caracteres
> etapa: 4
> fichas: cut, tr

O `cut` corta cada linha e fica com as colunas que você pedir; o `tr` troca
caractere por caractere:

  $ cut -d, -f2 gastos.csv        a coluna 2 (separador: vírgula)
  $ cut -d, -f2,4 gastos.csv      as colunas 2 e 4
  $ tr ';' ',' < a.csv            troca todo ; por ,
  $ tr -d '\r' < a.csv            apaga todo \r
  $ tr 'ab' 'xy' < a.txt          a→x e b→y, na mesma passada

O `tr` não abre arquivo: ele só lê a entrada, por isso o `<`.

MISSÃO: a `planilha.csv` veio de uma planilha brasileira: separador `;` e
vírgula nos decimais. Crie `dados.csv` igual a ela, mas com **`,` separando as
colunas e ponto nos decimais**.

> dica: são duas trocas ao mesmo tempo, e uma depende da outra: se fizer uma de cada vez, uma estraga a outra
> dica: o tr troca vários caracteres numa passada só: o primeiro da lista vira o primeiro da outra, e assim por diante
> solucao: head -n 3 planilha.csv
> solucao: tr ',;' '.,' < planilha.csv > dados.csv

```setup
gera_estacao e.csv 2025 40 5
tr ',.' ';,' < e.csv > planilha.csv
rm e.csv
```

```check
existe dados.csv
tr ',;' '.,' < "$ORIG/planilha.csv" | cmp -s - dados.csv \
  || falha "dados.csv devia ser a planilha com , no lugar de ; e . no lugar da vírgula decimal"
intacto planilha.csv
```

## n4-c · Ordenar e contar
> etapa: 4
> fichas: sort, uniq

  $ sort nomes.txt               em ordem alfabética
  $ sort -n numeros.txt          em ordem de número (sem -n, 10 vem antes de 9)
  $ sort -rn numeros.txt         do maior pro menor
  $ sort -t, -k4 -n gastos.csv   pela coluna 4, separador vírgula
  $ sort -u nomes.txt            em ordem e sem repetir
  $ sort nomes.txt | uniq -c     quantas vezes cada um aparece

O `uniq` só junta repetições **vizinhas**: quase sempre vem depois de um `sort`.
A receita mais famosa do terminal: `sort | uniq -c | sort -rn` — o ranking.

MISSÃO: em `gastos.csv`, qual **morador** (coluna 2) tem mais gastos lançados
(mais linhas)?

> dica: separe a coluna dos moradores e conte quantas vezes cada nome aparece
> dica: cut pra coluna, sort pra juntar os iguais, uniq pra contar; depois ordene pela contagem
> solucao: head -n 3 gastos.csv
> solucao: cut -d, -f2 gastos.csv | sort | uniq -c | sort -rn | head -n 3
> solucao: responder "$(tail -n +2 gastos.csv | cut -d, -f2 | sort | uniq -c | sort -rn | head -n 1 | tr -s ' ' | cut -d' ' -f3)"

```setup
gera_gastos gastos.csv 150 3
```

```check
resp "$(tail -n +2 "$ORIG/gastos.csv" | cut -d, -f2 | sort | uniq -c | sort -rn | head -n 1 | awk '{print $2}')"
```

## n4-p1 · 650 · Quanto de gás
> etapa: 4

Quantos gastos da categoria **gas** tem em `gastos.csv`?

> tags: grep
> dica: cada gasto é uma linha; a categoria está no meio dela, entre vírgulas
> dica: conte as linhas que casam; inclua as vírgulas no padrão pra não pegar outra coluna
> solucao: head -n 3 gastos.csv
> solucao: responder "$(grep -c ',gas,' gastos.csv)"

```setup
gera_gastos gastos.csv 200 6
```

```check
resp "$(tail -n +2 "$ORIG/gastos.csv" | cut -d, -f3 | grep -cx gas)"
```

## n4-p2 · 700 · Gritando
> etapa: 4

Crie `AVISO.txt` com o mesmo texto de `aviso.txt`, mas **todo em maiúsculas**.

> tags: tr
> dica: é trocar cada letra minúscula pela maiúscula dela
> dica: o tr conhece classes de caracteres com nome, entre [: e :]
> solucao: cat aviso.txt
> solucao: tr '[:lower:]' '[:upper:]' < aviso.txt > AVISO.txt

```setup
arq aviso.txt <<'FIM'
reuniao da republica na sexta as 20h
pauta: conta de luz, faxina do mes e a geladeira
quem faltar lava a louca por uma semana
FIM
```

```check
existe AVISO.txt
tr '[:lower:]' '[:upper:]' < "$ORIG/aviso.txt" | cmp -s - AVISO.txt || falha "AVISO.txt devia ser o aviso.txt todo em maiúsculas"
```

## n4-p3 · 750 · Só o que vale
> etapa: 4

O `servidor.conf` tem comentários (linhas que começam com `#`) e linhas em
branco. Crie `ativo.conf` só com as linhas de configuração, na mesma ordem.

> tags: grep
> dica: são dois tipos de linha pra jogar fora; o grep sabe mostrar as que NÃO casam
> dica: ^ é o começo da linha e $ o fim: ^$ é a linha vazia. Dá pra encadear dois grep
> solucao: cat servidor.conf
> solucao: grep -v '^#' servidor.conf | grep -v '^$' > ativo.conf

```setup
arq servidor.conf <<'FIM'
# configuração do servidor da república
# não mexa sem avisar no grupo

porta=8080
# porta antiga: 80
nome=casa7

# limite de usuários
maximo=12
tema=escuro
# fim
FIM
```

```check
existe ativo.conf
grep -v '^#' "$ORIG/servidor.conf" | grep -v '^$' | cmp -s - ativo.conf \
  || falha "ativo.conf devia ter só as 4 linhas de configuração, sem comentário e sem linha vazia"
```

## n4-p4 · 800 · Quem mora aqui
> etapa: 4

Crie `moradores.txt` com o nome de cada morador que aparece em `gastos.csv`
(coluna 2), **um por linha, em ordem alfabética, sem repetir** e sem o cabeçalho.

> tags: cut, sort
> dica: pegue a coluna, tire o cabeçalho, ordene sem repetidos
> dica: o sort tem uma flag que já tira os repetidos
> solucao: head -n 3 gastos.csv
> solucao: tail -n +2 gastos.csv | cut -d, -f2 | sort -u > moradores.txt

```setup
gera_gastos gastos.csv 120 7
```

```check
existe moradores.txt
tail -n +2 "$ORIG/gastos.csv" | cut -d, -f2 | LC_ALL=C sort -u | cmp -s - moradores.txt \
  || falha "moradores.txt devia ter cada morador uma vez só, em ordem, sem o cabeçalho"
```

## n4-p5 · 850 · O dia mais quente
> etapa: 4

Em `estacao.csv`, em que **data** a máxima (`tmax`, coluna 3) foi a mais alta?

> tags: sort, cut
> dica: ordene as linhas pela coluna da máxima, como número
> dica: o sort precisa saber o separador e a coluna; a linha campeã fica numa ponta
> solucao: head -n 3 estacao.csv
> solucao: sort -t, -k3 -n estacao.csv | tail -n 1
> solucao: responder "$(sort -t, -k3 -n estacao.csv | tail -n 1 | cut -d, -f1)"

```setup
gera_estacao estacao.csv 2025 120 2
```

```check
resp "$(tail -n +2 "$ORIG/estacao.csv" | sort -t, -k3 -rn | head -n 1 | cut -d, -f1)"
```

## n4-p6 · 900 · Linhas do Windows
> etapa: 4

O `notas.csv` veio de um computador com Windows: cada linha termina com um `\r`
escondido antes da quebra, e isso estraga a última coluna em qualquer conta.
Crie `notas_unix.csv` igual, mas **sem nenhum `\r`**.

> tags: tr
> dica: o \r é um caractere só; você quer apagar todos, não trocar por outro
> dica: o tr tem uma flag que apaga (delete)
> solucao: head -n 2 notas.csv
> solucao: tr -d '\r' < notas.csv > notas_unix.csv

```setup
printf 'aluno,nota\r\nana,7.5\r\nbia,8.0\r\ncaio,6.5\r\nduda,9.0\r\n' > notas.csv
```

```check
existe notas_unix.csv
printf 'aluno,nota\nana,7.5\nbia,8.0\ncaio,6.5\nduda,9.0\n' | cmp -s - notas_unix.csv \
  || falha "notas_unix.csv devia ser o notas.csv sem nenhum \\r (e sem perder as quebras de linha)"
```

## n4-p7 · 950 · O dia mais movimentado
> etapa: 4

Em `gastos.csv`, em que **data** (coluna 5) foram lançados mais gastos?

> tags: cut, sort, uniq
> dica: é a mesma receita de ranking: separar a coluna, juntar os iguais, contar, ordenar pela contagem
> dica: `cut ___ | sort | uniq -c | sort ___ | head -n 1`
> solucao: head -n 3 gastos.csv
> solucao: tail -n +2 gastos.csv | cut -d, -f5 | sort | uniq -c | sort -rn | head -n 3
> solucao: responder "$(tail -n +2 gastos.csv | cut -d, -f5 | sort | uniq -c | sort -rn | head -n 1 | tr -s ' ' | cut -d' ' -f3)"

```setup
gera_gastos gastos.csv 150 8
```

```check
resp "$(tail -n +2 "$ORIG/gastos.csv" | cut -d, -f5 | sort | uniq -c | sort -rn | head -n 1 | awk '{print $2}')"
```

## n4-p8 · 1000 · Uma vez só
> etapa: 4

O `inscritos.txt` tem um nome por linha, e muita gente se inscreveu mais de uma
vez. **Quantos nomes** aparecem **exatamente uma vez**?

> tags: sort, uniq
> dica: o uniq sabe mostrar só as linhas que não se repetem — mas só olha a vizinha
> dica: junte os iguais antes, filtre os únicos e conte
> solucao: head inscritos.txt
> solucao: responder "$(sort inscritos.txt | uniq -u | wc -l)"

```setup
awkr 'BEGIN{ semente(9)
  split("ana bia caio duda edu fabi gabi hugo ines joao kaio lara malu nina otto paulo rita saulo tais vini",n," ")
  for(i=1;i<=60;i++) print n[1+int(rnd()*rnd()*20)] }' > inscritos.txt
```

```check
resp "$(sort "$ORIG/inscritos.txt" | uniq -u | wc -l)"
```

## n4-p9 · 1050 · Os três maiores do mercado
> etapa: 4

Crie `top3.txt` com os **3 maiores valores** (coluna 4) entre os gastos de
**mercado** em `gastos.csv`: só os números, um por linha, do maior pro menor.

> tags: grep, cut, sort, head
> dica: são quatro passos encaixados: filtrar a categoria, separar o valor, ordenar, cortar
> dica: o valor é número: o sort precisa saber, e precisa saber que é do maior pro menor
> solucao: head -n 3 gastos.csv
> solucao: grep ',mercado,' gastos.csv | cut -d, -f4 | sort -rn | head -n 3 > top3.txt

```setup
gera_gastos gastos.csv 150 11
```

```check
existe top3.txt
tail -n +2 "$ORIG/gastos.csv" | awk -F, '$3=="mercado"{print $4}' | sort -rn | head -n 3 | cmp -s - top3.txt \
  || falha "top3.txt devia ter só os 3 maiores valores de mercado, um por linha, do maior pro menor"
```

## n4-p10 · 1100 · Campeão do lanche
> etapa: 4

Em `gastos.csv`, qual **morador** lançou mais gastos de **lanche**?

> tags: grep, cut, sort, uniq
> dica: dois filtros antes do ranking: ficar só com as linhas de lanche, depois separar a coluna do morador
> dica: `grep ___ | cut ___ | sort | uniq -c | sort ___ | head -n 1`
> solucao: head -n 3 gastos.csv
> solucao: grep ',lanche,' gastos.csv | cut -d, -f2 | sort | uniq -c | sort -rn | head -n 3
> solucao: responder "$(grep ',lanche,' gastos.csv | cut -d, -f2 | sort | uniq -c | sort -rn | head -n 1 | tr -s ' ' | cut -d' ' -f3)"

```setup
gera_gastos gastos.csv 150 15
```

```check
resp "$(tail -n +2 "$ORIG/gastos.csv" | grep ',lanche,' | cut -d, -f2 | sort | uniq -c | sort -rn | head -n 1 | awk '{print $2}')"
```

## n4-p11 · 1150 · Ranking de categorias
> etapa: 4

Crie `ranking.txt` com as **categorias** de `gastos.csv` (coluna 3), uma por
linha, da que tem **mais** gastos lançados pra que tem **menos**. Só os nomes:
sem o cabeçalho e sem as contagens.

> tags: cut, sort, uniq, tr
> dica: o ranking você já sabe fazer; o difícil é tirar o número que o uniq -c coloca na frente, com espaços
> dica: depois do ranking, `tr -s ' '` junta os espaços seguidos, e aí o cut consegue pegar o último campo
> solucao: head -n 3 gastos.csv
> solucao: tail -n +2 gastos.csv | cut -d, -f3 | sort | uniq -c | sort -rn | tr -s ' ' | cut -d' ' -f3 > ranking.txt

```setup
gera_gastos gastos.csv 150 12
```

```check
existe ranking.txt
tail -n +2 "$ORIG/gastos.csv" | cut -d, -f3 | sort | uniq -c | sort -rn | awk '{print $2}' | cmp -s - ranking.txt \
  || falha "ranking.txt devia ter só os nomes das categorias, da mais frequente pra menos, sem o cabeçalho"
```

## n4-p12 · 1200 · A palavra da chuva
> etapa: 4

O `diario.txt` tem frases soltas do caderno de campo. Qual é a **palavra que
mais aparece** (em qualquer linha)?

> tags: tr, sort, uniq
> dica: o uniq conta linhas, e aqui cada linha tem várias palavras; você precisa de uma palavra por linha
> dica: o tr troca um caractere por outro, e a quebra de linha também é um caractere (`\n`)
> solucao: head -n 3 diario.txt
> solucao: tr ' ' '\n' < diario.txt | sort | uniq -c | sort -rn | head -n 3
> solucao: responder "$(tr ' ' '\n' < diario.txt | sort | uniq -c | sort -rn | head -n 1 | tr -s ' ' | cut -d' ' -f3)"

```setup
awkr -v s=4 'BEGIN{ semente(s)
  split("chuva seca milho adubo praga safra colheita plantio irrigacao solo",p," ")
  for(i=1;i<=8;i++){ l=""; for(j=1;j<=7;j++) l=l (j>1?" ":"") p[1+int(rnd()*rnd()*10)]; print l } }' > diario.txt
```

```check
resp "$(tr ' ' '\n' < "$ORIG/diario.txt" | sort | uniq -c | sort -rn | head -n 1 | awk '{print $2}')"
```

## n4-p13 · 1250 · Mesmo e-mail, caixa diferente
> etapa: 4

O `emails.txt` tem um e-mail por linha, mas o pessoal digitou de qualquer jeito
(`Ana@usp.br`, `ANA@USP.BR`, `ana@usp.br`). Para e-mail, maiúscula e minúscula
são o **mesmo** endereço. Quantos **endereços diferentes** existem na lista?

> tags: tr, sort, uniq, wc
> dica: se as letras forem todas do mesmo tamanho, as variações viram a mesma linha
> dica: `tr` com as classes `[:upper:]` e `[:lower:]`, depois sort -u e contar as linhas
> solucao: head emails.txt
> solucao: responder "$(tr '[:upper:]' '[:lower:]' < emails.txt | sort -u | wc -l)"

```setup
awkr -v s=3 'BEGIN{ semente(s)
  split("ana bia caio duda edu fabi gabi hugo",n," "); split("gmail.com usp.br",d," ")
  for(i=1;i<=30;i++){ e=n[1+int(rnd()*8)] "@" d[1+int(rnd()*2)]; if(rnd()<0.4) e=toupper(e); else if(rnd()<0.3) e=toupper(substr(e,1,1)) substr(e,2); print e } }' > emails.txt
```

```check
resp "$(tr '[:upper:]' '[:lower:]' < "$ORIG/emails.txt" | sort -u | wc -l)"
```

## n5-a · Achar pelo nome
> etapa: 5
> fichas: find

O `ls -R` mostra tudo; o `find` mostra só o que você pedir, em qualquer profundidade:

  $ find docs                         tudo dentro de docs, um caminho por linha
  $ find docs -name '*.pdf'           só os que terminam em .pdf
  $ find docs -type d                 só as pastas (f = arquivos)
  $ find . -name 'relat*' -type f     arquivo E com nome começando em relat

O padrão vai **entre aspas**: sem elas, o shell troca o `*` antes do find ver.
E não são flags soltas: é uma expressão, testada da esquerda pra direita.

MISSÃO: quantos arquivos `.pdf` existem dentro de `faculdade/`, em qualquer subpasta?

> dica: o find desce sozinho por todas as subpastas; filtre pelo final do nome
> dica: um caminho por linha: dá pra contar com o que você já conhece
> solucao: find faculdade -name '*.pdf' | head
> solucao: responder "$(find faculdade -name '*.pdf' | wc -l)"

```setup
for s in 2024-1 2024-2 2025-1; do
  for m in calculo fisica quimica; do
    mkdir -p "faculdade/$s/$m/listas"
    echo x > "faculdade/$s/$m/ementa.pdf"
    echo x > "faculdade/$s/$m/anotacoes.txt"
  done
done
for n in 1 2 3; do echo x > "faculdade/2024-2/fisica/listas/lista$n.pdf"; done
echo x > faculdade/2025-1/calculo/listas/lista1.pdf
echo x > faculdade/2025-1/calculo/listas/lista1.pdf.txt
echo x > faculdade/leia-me.txt
```

```check
resp "$(find "$ORIG/faculdade" -type f -name '*.pdf' | wc -l)"
```

## n5-b · Pelo tamanho e pela data
> etapa: 5
> fichas: find

O find também filtra pelo que o arquivo **é**, não só pelo nome:

  $ find . -size +5000k          maior que 5000 KB (-5000k: menor; c = bytes)
  $ find . -mtime -7             mexido nos últimos 7 dias (+30: há mais de 30)
  $ find . -newer prova.txt      mais novo que o prova.txt
  $ find . -type d -empty        pastas vazias
  $ find . -maxdepth 1           sem descer nas subpastas

O GNU entende `-size +5M`; o busybox não (só `k` e `c`). Em mega: multiplique por 1000.

MISSÃO: em `downloads/` tem só **um** arquivo com mais de 5 MB. Qual?
(responda o nome do arquivo)

> dica: o tamanho é um teste do find, com + pra "maior que"
> dica: a unidade vem colada no número; aqui a que existe é k (5 MB são 5000 dela)
> solucao: find downloads -size +5000k
> solucao: responder "$(find downloads -type f -size +5000k)"

```setup
bytes downloads/foto1.jpg 900000
bytes downloads/foto2.jpg 1200000
bytes downloads/apostila.pdf 3000000
bytes downloads/curso/aula3.mp4 7340032
bytes downloads/curso/aula3.srt 40000
bytes downloads/instalador.zip 4800000
```

```check
resp_arquivo aula3.mp4
```

## n5-c · Da lista pro comando
> etapa: 5
> fichas: xargs

O cano entrega **texto**, mas o `rm`, o `cp` e o `wc` querem **argumentos**. O
`xargs` lê a entrada e monta o comando com ela:

  $ find . -name '*.tmp' | xargs rm          apaga cada um que o find achou
  $ find . -name '*.csv' | xargs wc -l       linhas de cada um, e o total
  $ find . -name '*.jpg' | xargs -I{} cp {} fotos/    {} = cada item

Nome com espaço quebra o xargs comum (vira dois argumentos). Pra esses:
`find ... -print0 | xargs -0 ...` — cada nome termina num caractere nulo.

MISSÃO: apague **usando o xargs** todos os arquivos `.tmp` dentro de `projeto/`,
em qualquer subpasta. O resto fica como está.

> dica: primeiro só liste com o find e confira; depois mande a lista pro xargs
> dica: o comando que o xargs vai montar é o de apagar
> solucao: find projeto -name '*.tmp'
> solucao: find projeto -name '*.tmp' | xargs rm

```setup
mkdir -p projeto/src/util projeto/docs projeto/build
for f in projeto/src/main.c projeto/src/util/str.c projeto/docs/manual.md projeto/README; do echo x > "$f"; done
for f in projeto/src/main.tmp projeto/src/util/a.tmp projeto/build/b.tmp projeto/c.tmp; do echo x > "$f"; done
echo x > projeto/docs/tmp.md
```

```check
[ -z "$(find projeto -name '*.tmp')" ] || falha "ainda tem .tmp: $(find projeto -name '*.tmp' | head -n 3 | tr '\n' ' ')"
intacto_exceto '\.tmp$'
usou xargs
```

## n5-p1 · 750 · Perdido no fundo
> etapa: 5

Em algum lugar dentro de `arquivo/` tem um `contrato.pdf`. Responda o caminho
dele a partir da arena (no formato `arquivo/a/b/contrato.pdf`).

> tags: find
> dica: o find procura pelo nome exato também, sem asterisco
> solucao: find arquivo -name contrato.pdf
> solucao: responder "$(find arquivo -name contrato.pdf)"

```setup
for a in 2021 2022 2023 2024; do for m in jan abr jul out; do
  mkdir -p "arquivo/$a/$m"; echo x > "arquivo/$a/$m/recibo.pdf"; done; done
echo x > arquivo/2023/jul/contrato.pdf
echo x > arquivo/2022/contrato.pdf.bak
```

```check
resp_um_de arquivo/2023/jul/contrato.pdf ./arquivo/2023/jul/contrato.pdf
```

## n5-p2 · 800 · Pastas vazias
> etapa: 5

Quantas **pastas vazias** existem dentro de `projeto/` (em qualquer nível)?

> tags: find
> dica: o find tem um teste pra vazio; e você quer só pastas
> dica: junte os dois testes e conte as linhas
> solucao: find projeto -type d -empty
> solucao: responder "$(find projeto -type d -empty | wc -l)"

```setup
mkdir -p projeto/src/velho projeto/src/novo projeto/docs/img projeto/docs/rascunho \
  projeto/build/x86 projeto/build/arm projeto/testes
echo x > projeto/src/novo/main.c
echo x > projeto/docs/img/logo.png
echo x > projeto/build/x86/app
```

```check
resp "$(find "$ORIG/projeto" -type d -empty | wc -l)"
```

## n5-p3 · 850 · O que mexeu esta semana
> etapa: 5

Quantos arquivos dentro de `notas/` foram modificados **nos últimos 7 dias**?

> tags: find, data
> dica: a data de modificação é um teste do find; o número conta em dias
> dica: - na frente do número quer dizer "menos que"; filtre só arquivos e conte
> solucao: find notas -type f -mtime -7
> solucao: responder "$(find notas -type f -mtime -7 | wc -l)"

```setup
mkdir -p notas/calculo notas/fisica notas/quimica
i=0
for f in notas/calculo/aula1 notas/calculo/aula2 notas/calculo/aula3 notas/fisica/aula1 \
         notas/fisica/aula2 notas/quimica/aula1 notas/quimica/aula2 notas/leia-me; do
  i=$((i + 1)); echo x > "$f.txt"
done
quando '2 days ago' notas/calculo/aula3.txt
quando '5 days ago' notas/fisica/aula2.txt
quando '1 day ago' notas/quimica/aula2.txt
quando '20 days ago' notas/calculo/aula1.txt
quando '40 days ago' notas/calculo/aula2.txt
quando '12 days ago' notas/fisica/aula1.txt
quando '9 days ago' notas/quimica/aula1.txt
quando '60 days ago' notas/leia-me.txt
```

```check
resp 3
```

## n5-p4 · 900 · O mais pesado das fotos
> etapa: 5

Dentro de `fotos/` (com subpastas) só um arquivo passa de **2 MB**. Qual? Responda o nome.

> tags: find
> dica: o tamanho é um teste do find, com + pra "maior que"; o busybox conta em k
> solucao: find fotos -type f -size +2000k
> solucao: responder "$(find fotos -type f -size +2000k)"

```setup
bytes fotos/praia/p1.jpg 800000
bytes fotos/praia/p2.jpg 1900000
bytes fotos/serra/s1.jpg 1500000
bytes fotos/serra/panorama.jpg 2600000
bytes fotos/sitio/v1.jpg 2000000
bytes fotos/sitio/v2.jpg 600000
```

```check
resp_arquivo panorama.jpg
```

## n5-p5 · 950 · Linhas de todos os CSV
> etapa: 5

Quantas linhas os arquivos `.csv` dentro de `dados/` têm **somadas**? (todas as
linhas, cabeçalho incluído; só os .csv)

> tags: find, xargs, wc
> dica: ache os arquivos com o find e entregue a lista como argumentos pra quem conta
> dica: com vários arquivos, o wc -l mostra uma linha de total no fim
> solucao: find dados -name '*.csv' | xargs wc -l
> solucao: responder "$(find dados -name '*.csv' | xargs cat | wc -l)"

```setup
mkdir -p dados/2023 dados/2024 dados/republica/antigos
gera_estacao dados/2023/estacao.csv 2023 45 1
gera_estacao dados/2024/estacao.csv 2024 60 2
gera_gastos dados/republica/gastos.csv 33 4
gera_gastos dados/republica/antigos/gastos.csv 18 5
echo "isso não é csv" > dados/leia-me.txt
gera_estacao dados/2024/estacao.csv.bak 2024 10 3
```

```check
resp "$(find "$ORIG/dados" -name '*.csv' -exec cat {} + | wc -l)"
```

## n5-p6 · 1000 · Juntar os PDF
> etapa: 5

Copie todos os `.pdf` espalhados dentro de `material/` pra pasta `entrega/`
(todos juntos, sem subpasta). Os originais ficam onde estão.

> tags: find, xargs, cp
> dica: o find acha; falta um jeito de rodar o cp pra cada um, com a pasta de destino no fim
> dica: o xargs põe cada item onde você marcar com -I
> solucao: find material -name '*.pdf'
> solucao: find material -name '*.pdf' | xargs -I{} cp {} entrega/

```setup
mkdir -p entrega material/calculo/listas material/fisica material/quimica/provas
for f in calculo/listas/lista1 calculo/listas/lista2 fisica/apostila quimica/provas/p1 quimica/tabela; do
  echo "$f" > "material/$f.pdf"; done
echo x > material/fisica/rascunho.txt
```

```check
[ "$(ls entrega | sort | tr '\n' ' ')" = "apostila.pdf lista1.pdf lista2.pdf p1.pdf tabela.pdf " ] \
  || falha "entrega/ devia ter os 5 pdf, e mais nada: $(ls entrega | tr '\n' ' ')"
intacto material
```

## n5-p7 · 1050 · Velhos de verdade
> etapa: 5

Apague os arquivos de `backups/` (em qualquer subpasta) modificados **há mais de
30 dias**. Os recentes ficam.

> tags: find
> dica: confira a lista antes de apagar: o mesmo teste de data, com + agora
> dica: o find sabe apagar o que achou (vai no fim da expressão); ou mande a lista pro xargs
> solucao: find backups -type f -mtime +30
> solucao: find backups -type f -mtime +30 | xargs rm

```setup
mkdir -p backups/fotos backups/docs
for f in fotos/jan fotos/fev fotos/out docs/a docs/b docs/c leia-me; do echo x > "backups/$f.bak"; done
quando '90 days ago' backups/fotos/jan.bak
quando '60 days ago' backups/fotos/fev.bak
quando '45 days ago' backups/docs/a.bak
quando '3 days ago' backups/fotos/out.bak
quando '10 days ago' backups/docs/b.bak
quando '29 days ago' backups/docs/c.bak
```

```check
[ "$(cd backups && find . -type f | sort | tr '\n' ' ')" = "./docs/b.bak ./docs/c.bak ./fotos/out.bak ./leia-me.bak " ] \
  || falha "sobrou: $(cd backups && find . -type f | sort | tr '\n' ' ')— devia sobrar só o que tem menos de 30 dias"
```

## n5-p8 · 1100 · Nomes com espaço
> etapa: 5

Apague **usando o xargs** todos os `.log` dentro de `servidor/`. Cuidado: alguns
nomes têm espaço. O resto fica como está.

> tags: find, xargs, espaço
> dica: o xargs comum separa por espaço: "log antigo.log" vira dois arquivos que não existem
> dica: o find e o xargs combinam um separador que nenhum nome tem (o caractere nulo)
> solucao: find servidor -name '*.log'
> solucao: find servidor -name '*.log' -print0 | xargs -0 rm

```setup
mkdir -p "servidor/web" "servidor/banco de dados"
for f in "servidor/web/acesso.log" "servidor/web/erro antigo.log" "servidor/banco de dados/lento.log" \
         "servidor/sistema.log"; do echo x > "$f"; done
echo x > "servidor/web/acesso"
echo x > "servidor/web/erro"
echo x > "servidor/banco de dados/config.ini"
```

```check
[ -z "$(find servidor -name '*.log')" ] || falha "ainda tem .log: $(find servidor -name '*.log' | tr '\n' ' ')"
intacto_exceto '\.log$'
usou xargs
```

## n5-p9 · 1150 · O mais novo que a prova
> etapa: 5

Quais arquivos de `trabalho/` foram mexidos **depois** do `trabalho/prova.txt`?
Crie `depois.txt` com o caminho de cada um (como o find mostra, começando em
`trabalho/`), um por linha, em ordem alfabética. Sem o próprio prova.txt.

> tags: find, sort
> dica: o find compara a data com a de outro arquivo
> dica: só arquivos; ordene antes de salvar
> solucao: find trabalho -type f -newer trabalho/prova.txt
> solucao: find trabalho -type f -newer trabalho/prova.txt | sort > depois.txt

```setup
mkdir -p trabalho/cap1 trabalho/cap2
for f in prova cap1/intro cap1/metodo cap2/resultado cap2/discussao conclusao; do echo x > "trabalho/$f.txt"; done
quando '10 days ago' trabalho/prova.txt
quando '20 days ago' trabalho/cap1/intro.txt
quando '15 days ago' trabalho/cap1/metodo.txt
quando '5 days ago' trabalho/cap2/resultado.txt
quando '2 days ago' trabalho/cap2/discussao.txt
quando '11 days ago' trabalho/conclusao.txt
```

```check
existe depois.txt
printf 'trabalho/cap2/discussao.txt\ntrabalho/cap2/resultado.txt\n' | cmp -s - depois.txt \
  || falha "depois.txt devia ter os 2 arquivos mais novos que a prova, em ordem"
```

## n6-a · Sobreviver no vi
> etapa: 6
> fichas: vi

Numa VM crua não tem nano, nem VS Code: tem `vi`. Ele tem **modos**: no
normal, cada tecla é um comando; no de inserção, você digita texto.

  $ vi convite.txt     abre (no modo normal)
    h j k l            ← ↓ ↑ → (as setas também funcionam)
    i                  entra no modo de inserção, antes do cursor
    Esc                volta pro modo normal
    x                  apaga o caractere sob o cursor
    dd                 apaga a linha inteira
    u                  desfaz
    /texto Enter       busca
    :wq Enter          salva e sai        :q! Enter   sai SEM salvar

Travou? **Esc, Esc, `:q!`, Enter.** Sempre funciona.

MISSÃO: no `convite.txt`, a data está errada: troque `14/11` por `21/11`. E
apague a linha que diz `RASCUNHO`. Salve e saia.

> dica: ache a data com a busca; no modo normal, x apaga o que está sob o cursor, e o i deixa você digitar
> dica: na linha do rascunho, dd apaga ela inteira; :wq salva e sai
> solucao: # vi convite.txt → /14 → apagar 14 com x x → i 21 Esc → /RASCUNHO → dd → :wq
> solucao: sed -i -e 's|14/11|21/11|' -e '/RASCUNHO/d' convite.txt

```setup
arq convite.txt <<'FIM'
churrasco de fim de semestre
RASCUNHO - apagar esta linha antes de mandar
data: 14/11, a partir das 13h
local: quintal da república
cada um leva o que for beber
FIM
```

```check
printf 'churrasco de fim de semestre\ndata: 21/11, a partir das 13h\nlocal: quintal da república\ncada um leva o que for beber\n' \
  | cmp -s - convite.txt || falha "convite.txt devia ficar igual, só com 21/11 e sem a linha do RASCUNHO"
```

## n6-b · Trocar sem abrir
> etapa: 6
> fichas: sed

Pra trocar a mesma coisa em muitas linhas (ou muitos arquivos), não se abre
editor: se passa o texto pelo `sed`, que aplica uma receita linha por linha.

  $ sed 's/velho/novo/' a.txt       troca a 1ª ocorrência de cada linha (mostra na tela)
  $ sed 's/velho/novo/g' a.txt      troca todas (g = global)
  $ sed 's|/home/a|/home/b|' a.txt  outro separador, quando o texto tem /
  $ sed 's/a/b/g' a.txt > b.txt     o original fica; o resultado vai pro b.txt

O padrão é uma expressão regular: `.` casa qualquer caractere, `^` é o começo
da linha e `$` o fim.

MISSÃO: no `cardapio.txt`, todo `frango` virou `frago`. Crie `cardapio_certo.txt`
com o texto **todo** corrigido. O original fica como está.

> dica: é uma troca só, mas tem linha com o erro mais de uma vez
> dica: sem o g no fim, só a primeira de cada linha é trocada
> solucao: grep frago cardapio.txt
> solucao: sed 's/frago/frango/g' cardapio.txt > cardapio_certo.txt

```setup
arq cardapio.txt <<'FIM'
segunda: frago grelhado com arroz
terça: macarrão ao sugo
quarta: frago assado, farofa de frago
quinta: feijoada
sexta: escondidinho de frago com frago desfiado por cima
FIM
```

```check
existe cardapio_certo.txt
sed 's/frago/frango/g' "$ORIG/cardapio.txt" | cmp -s - cardapio_certo.txt \
  || falha "cardapio_certo.txt devia ser o cardápio com TODO frago trocado por frango"
intacto cardapio.txt
```

## n6-c · No lugar e por endereço
> etapa: 6
> fichas: sed

O sed também escolhe **quais linhas** e pode gravar no próprio arquivo:

  $ sed -n '5,8p' a.txt            só as linhas 5 a 8 (-n: só imprime o que pedir)
  $ sed '1d' a.csv                 sem a 1ª linha        sed '$d'  sem a última
  $ sed '/^#/d' a.conf             sem as linhas que começam com #
  $ sed '/sala 3/s/ok/FALHA/' log  troca só nas linhas que têm "sala 3"
  $ sed -i 's/a/b/' a.txt          grava no próprio arquivo (-i = in place)

Antes do `-i`, rode sem ele e olhe a saída: o `-i` não tem desfazer.
(No Mac o `-i` pede um argumento: `sed -i '' ...`.)

MISSÃO: no `app.conf`, mude **no próprio arquivo** o `nivel=1` pra `nivel=3`,
mas **só na seção** `[producao]` (a linha logo depois dela). A seção `[teste]`
também tem `nivel=1` e fica como está.

> dica: as duas linhas são iguais; o que muda é o número da linha onde cada uma está
> dica: o sed aceita um número de linha na frente do s; ache o número com o grep
> solucao: grep -n nivel app.conf
> solucao: sed -i '6s/nivel=1/nivel=3/' app.conf

```setup
arq app.conf <<'FIM'
[teste]
nivel=1
porta=8081

[producao]
nivel=1
porta=80
FIM
```

```check
printf '[teste]\nnivel=1\nporta=8081\n\n[producao]\nnivel=3\nporta=80\n' | cmp -s - app.conf \
  || falha "app.conf devia ter nivel=3 só no [producao]; o [teste] continua nivel=1"
```

## n6-p1 · 850 · De novo a linha 42
> etapa: 6

O que está escrito na **linha 42** de `diario.txt`? Agora com um comando só.

> tags: sed
> dica: o sed pode imprimir uma linha pelo número, se você mandar ele ficar quieto no resto
> solucao: responder "$(sed -n 42p diario.txt)"

```setup
awk 'BEGIN{ split("chuva fraca|sol forte|vento sul|garoa|nublado|calor seco|chuva forte|neblina",c,"|")
  for(d=1;d<=80;d++) printf "dia %d: %s, %d graus\n", d, c[1+(d*3)%8], 14+(d*7)%17 }' > diario.txt
```

```check
resp "$(sed -n 42p "$ORIG/diario.txt")"
```

## n6-p2 · 900 · Ano novo
> etapa: 6

A `agenda.txt` foi copiada do ano passado. Troque **no próprio arquivo** todo
`2024` por `2025`.

> tags: sed
> dica: confira a troca na tela antes de gravar
> dica: g pra todas da linha, -i pra gravar
> solucao: grep 2024 agenda.txt
> solucao: sed -i 's/2024/2025/g' agenda.txt

```setup
arq agenda.txt <<'FIM'
10/03/2024 começo das aulas
15/04/2024 prova de cálculo (sala 2024 do bloco B)
20/05/2024 entrega do relatório
01/07/2024 férias até 01/08/2024
FIM
```

```check
sed 's/2024/2025/g' "$ORIG/agenda.txt" | cmp -s - agenda.txt || falha "agenda.txt devia ter todo 2024 trocado por 2025"
```

## n6-p3 · 950 · Cabeçalho fora
> etapa: 6

Tire **no próprio arquivo** a primeira linha (o cabeçalho) de `dados.csv`.

> tags: sed
> dica: o d apaga linha; um número na frente diz qual
> solucao: head -n 2 dados.csv
> solucao: sed -i 1d dados.csv

```setup
gera_estacao dados.csv 2025 30 4
```

```check
tail -n +2 "$ORIG/dados.csv" | cmp -s - dados.csv || falha "dados.csv devia ficar igual, só sem a 1ª linha"
```

## n6-p4 · 1000 · A casa mudou
> etapa: 6

O `backup.conf` aponta pra `/home/ana/docs`, mas a pasta agora é
`/home/bia/arquivos`. Corrija **no próprio arquivo**, em todas as linhas.

> tags: sed, separador
> dica: o texto tem barras, e a barra é o separador do s///
> dica: o sed aceita outro caractere como separador; o primeiro depois do s manda
> solucao: grep home backup.conf
> solucao: sed -i 's|/home/ana/docs|/home/bia/arquivos|g' backup.conf

```setup
arq backup.conf <<'FIM'
origem=/home/ana/docs
destino=/mnt/hd/backup
excluir=/home/ana/docs/tmp
log=/home/ana/docs/backup.log
FIM
```

```check
printf 'origem=/home/bia/arquivos\ndestino=/mnt/hd/backup\nexcluir=/home/bia/arquivos/tmp\nlog=/home/bia/arquivos/backup.log\n' \
  | cmp -s - backup.conf || falha "backup.conf devia apontar pra /home/bia/arquivos em todas as linhas"
```

## n6-p5 · 1050 · Um trecho do log
> etapa: 6

Salve em `trecho.log` as linhas **100 a 120** de `servidor.log` (as duas incluídas).

> tags: sed
> dica: o sed aceita um intervalo de linhas: início, vírgula, fim
> solucao: sed -n '100,120p' servidor.log > trecho.log

```setup
awk 'BEGIN{ for(i=1;i<=400;i++) printf "%04d %s requisição %d\n", i, (i%17==0)?"ERRO":"ok", i*7 }' > servidor.log
```

```check
existe trecho.log
sed -n '100,120p' "$ORIG/servidor.log" | cmp -s - trecho.log || falha "trecho.log devia ter as linhas 100 a 120, e só elas"
```

## n6-p6 · 1100 · Desligar sem apagar
> etapa: 6

No `servicos.conf`, **comente** (ponha `#` no começo) a linha que tem `modo=teste`,
no próprio arquivo. Nenhuma outra muda.

> tags: sed, endereço
> dica: escolha a linha pelo conteúdo, e troque o começo dela
> dica: um padrão entre barras antes do s diz em qual linha trocar; ^ é o começo
> solucao: grep -n modo servicos.conf
> solucao: sed -i '/modo=teste/s/^/#/' servicos.conf

```setup
arq servicos.conf <<'FIM'
nome=painel
modo=producao
porta=80
modo=teste
porta_teste=8080
FIM
```

```check
printf 'nome=painel\nmodo=producao\nporta=80\n#modo=teste\nporta_teste=8080\n' | cmp -s - servicos.conf \
  || falha "servicos.conf devia ter só a linha modo=teste comentada"
```

## n6-p7 · 1150 · Vírgula de número
> etapa: 6

O `medidas.txt` tem números com vírgula decimal (`12,5`) e também vírgula de
texto (`altura, peso`). Crie `medidas_ponto.txt` trocando **só a vírgula
decimal** por ponto. A vírgula entre palavras fica.

> tags: sed, regex, grupos
> dica: a vírgula decimal é a que tem dígito dos dois lados
> dica: \( \) guarda um pedaço, e \1 \2 devolvem o que foi guardado
> dica: `s/\(___\),\(___\)/\1.\2/g`
> solucao: cat medidas.txt
> solucao: sed 's/\([0-9]\),\([0-9]\)/\1.\2/g' medidas.txt > medidas_ponto.txt

```setup
arq medidas.txt <<'FIM'
planta 1: altura, peso e folhas = 12,5 cm, 3,75 g, 8
planta 2: altura, peso e folhas = 10,0 cm, 2,9 g, 6
planta 3: sem medida, perdida
planta 4: altura, peso e folhas = 15,25 cm, 4,1 g, 11
FIM
```

```check
existe medidas_ponto.txt
printf 'planta 1: altura, peso e folhas = 12.5 cm, 3.75 g, 8\nplanta 2: altura, peso e folhas = 10.0 cm, 2.9 g, 6\nplanta 3: sem medida, perdida\nplanta 4: altura, peso e folhas = 15.25 cm, 4.1 g, 11\n' \
  | cmp -s - medidas_ponto.txt || falha "medidas_ponto.txt devia ter ponto só nos decimais; a vírgula entre palavras fica"
```

## n6-p8 · 1200 · Faxina no texto
> etapa: 6

O `relatorio.txt` tem **linhas vazias** e **espaços sobrando no fim** das linhas.
Arrume no próprio arquivo: sem linha vazia e sem espaço no fim de nenhuma linha.

> tags: sed, regex
> dica: são duas receitas; o sed aceita várias de uma vez com -e
> dica: linha vazia é ^$; espaços no fim é " *$" (espaço, asterisco, fim)
> solucao: cat relatorio.txt
> solucao: sed -i -e 's/ *$//' -e '/^$/d' relatorio.txt

```setup
printf 'Relatório da semana   \n\nVisitas: 12  \nProblemas: nenhum\n\n\nPróxima reunião: sexta \n' > relatorio.txt
```

```check
printf 'Relatório da semana\nVisitas: 12\nProblemas: nenhum\nPróxima reunião: sexta\n' | cmp -s - relatorio.txt \
  || falha "relatorio.txt devia ficar sem linha vazia e sem espaço no fim das linhas"
```

## n6-p9 · 1250 · O professor trocou
> etapa: 6

Em **todos** os `.txt` de `disciplinas/`, troque `Prof. Silva` por `Profa. Souza`,
no próprio arquivo. Os outros nomes ficam.

> tags: sed, glob
> dica: o sed -i aceita vários arquivos de uma vez
> dica: o ponto casa qualquer caractere: no padrão, \. é o ponto de verdade
> solucao: grep -l Silva disciplinas/*.txt
> solucao: sed -i 's/Prof\. Silva/Profa. Souza/g' disciplinas/*.txt

```setup
mkdir -p disciplinas
printf 'Cálculo I\nProf. Silva\nsala 12\n' > disciplinas/calculo.txt
printf 'Física I\nProf. Lima\nmonitor: Prof. Silva\n' > disciplinas/fisica.txt
printf 'Química\nProf. Silva e Prof. Ramos\nProfX Silva não é ele\n' > disciplinas/quimica.txt
printf 'Prof. Silva\n' > disciplinas/notas.md
```

```check
for f in calculo fisica quimica; do
  sed 's/Prof\. Silva/Profa. Souza/g' "$ORIG/disciplinas/$f.txt" | cmp -s - "disciplinas/$f.txt" \
    || falha "disciplinas/$f.txt devia ter todo Prof. Silva trocado por Profa. Souza, e mais nada"
done
intacto disciplinas/notas.md
```
