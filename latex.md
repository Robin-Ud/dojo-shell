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
`papel a4`, `carregou size12.clo` (o .fls), `sem_aviso [regex]`,
`fonte "trecho" italico|negrito|reto` (em que fonte saiu; pede `pdftohtml` no requer).
A solução reescreve o `main.tex` (heredoc ou `sed`).

## x1-a · O esqueleto
> etapa: 1
> tipo: fazer
> requer: latexmk, pdftotext
> fichas: tex, latex, documentclass

LaTeX não é um editor de texto: é um **compilador**. Você escreve texto puro num
arquivo `.tex`, com comandos que dizem o que cada coisa é, e o compilador monta o
PDF. É igual a um script: o arquivo é o programa, e o PDF é o que ele produz.

O menor documento que compila:

  \documentclass{article}     que tipo de documento é
                              (aqui fica o preâmbulo: pacotes e configuração)
  \begin{document}
  Olá, mundo.                 o texto que vai pro PDF
  \end{document}

Tudo que vai pra página fica entre `\begin{document}` e `\end{document}`.

Nesta trilha, a arena tem um `main.tex` e quase sempre um `objetivo.pdf`, que é o
que tem que sair. Comandos da arena:

  $ compilar          compila agora e mostra o erro com a linha (não gasta tentativa)
  $ ver               abre o objetivo.pdf e o seu main.pdf (recarregam sozinhos)
  $ code main.tex     abre no VS Code (vi main.tex também serve)
  $ pronto            o xeque compila e confere

O `compilar` usa o **latexmk**, que chama o pdflatex quantas vezes precisar. Os
arquivos que aparecem ao lado (`.aux`, `.log`, `.fls`) são de apoio; o `.log`
conta tudo o que aconteceu, e é lá que mora a mensagem de erro inteira.

MISSÃO: o `main.tex` tem só o texto do aviso da horta. Ponha o esqueleto em
volta pra ele compilar com o texto inteiro no PDF.

> dica: primeiro a classe (que tipo de documento é); depois o texto tem que ficar dentro do ambiente document
> dica: o ambiente abre com `\begin{...}` e fecha com `\end{...}`, com o mesmo nome nos dois
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \begin{document}
> solucao: Aviso da horta: a rega das terças passou para as quartas, depois das 18h.
> solucao: Quem pegar a mangueira devolve no armário da lavanderia.
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
Aviso da horta: a rega das terças passou para as quartas, depois das 18h.
Quem pegar a mangueira devolve no armário da lavanderia.
X
alvo <<'X'
\documentclass{article}
\begin{document}
Aviso da horta: a rega das terças passou para as quartas, depois das 18h.
Quem pegar a mangueira devolve no armário da lavanderia.
\end{document}
X
```

```check
compila
no_pdf "Aviso da horta: a rega das terças passou para as quartas, depois das 18h."
no_pdf "Quem pegar a mangueira devolve no armário da lavanderia."
```

## x1-b · Parágrafo, comentário e os especiais
> etapa: 1
> tipo: arrumar
> requer: latexmk, pdftotext
> fichas: paragrafo, comentario, especiais

No `.tex`, o jeito como você quebra as linhas não importa:

  Uma frase por linha.        vira:  Uma frase por linha. Outra frase,
  Outra frase,                       mesmo parágrafo.
  mesmo parágrafo.

  Linha em branco acima:      vira um parágrafo novo, com recuo
  parágrafo novo.

Vários espaços valem um; Enter sozinho vale um espaço. **Parágrafo novo = linha
em branco.** (O `\\` quebra a linha mas não começa parágrafo; quase nunca é o que
você quer.)

O `%` começa um **comentário**: dali até o fim da linha, o LaTeX ignora.

  Texto que aparece. % nota pra mim, não sai no PDF

E dez caracteres têm função no LaTeX, então não saem como estão:

  \  comando    { } grupo    $ matemática    % comentário    & coluna de tabela
  #  parâmetro  _ ^ índice e expoente        ~ espaço que não quebra

Pra escrever quase todos, é só pôr `\` na frente: `\$`, `\%`, `\&`, `\#`, `\_`,
`\{`, `\}`. Os três teimosos têm nome: `\textbackslash`, `\textasciitilde`,
`\textasciicircum`.

MISSÃO: o `main.tex` das regras da cozinha não compila, e o objetivo tem **dois
parágrafos** (a regra da louça num, o dinheiro no outro). Arrume os dois problemas.
Rode `compilar` e leia o erro, e `ver` pra comparar.

> dica: são duas coisas: o que separa parágrafo no LaTeX, e quais caracteres do texto têm função especial
> dica: o $ abre a matemática e o % comenta o resto da linha; os dois aceitam a barra na frente
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \begin{document}
> solucao: Regras da cozinha: cada um lava o que usou no mesmo dia.
> solucao:
> solucao: A vaquinha do gás é R\$ 15 por pessoa e vence dia 10.
> solucao: Quem atrasar paga 100\% a mais no mês seguinte.
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
Regras da cozinha: cada um lava o que usou no mesmo dia.
A vaquinha do gás é R$ 15 por pessoa e vence dia 10.
Quem atrasar paga 100% a mais no mês seguinte.
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
Regras da cozinha: cada um lava o que usou no mesmo dia.

A vaquinha do gás é R\$ 15 por pessoa e vence dia 10.
Quem atrasar paga 100\% a mais no mês seguinte.
\end{document}
X
```

```check
compila
no_pdf "A vaquinha do gás é R$ 15 por pessoa e vence dia 10."
no_pdf "Quem atrasar paga 100% a mais no mês seguinte."
paragrafos 2
```

## x1-c · Seções e sumário
> etapa: 1
> tipo: fazer
> requer: latexmk, pdftotext
> fichas: section, tableofcontents, babel

Num trabalho você não escolhe fonte e tamanho do título: diz que **é** uma seção,
e o LaTeX numera, formata e anota pro sumário.

  \section{Introdução}            1 Introdução
  \subsection{Objetivo}           1.1 Objetivo
  \section*{Agradecimentos}       sem número, e fora do sumário

O número vem sozinho: o título vai sem ele.

O **sumário** é um comando só, `\tableofcontents`, onde ele deve aparecer. Ele
precisa de duas compilações (a primeira anota os títulos no `.toc`, a segunda lê),
mas o `compilar` já roda quantas forem precisas.

Sozinho, o LaTeX escreve "Contents". As palavras fixas vêm da língua do
documento, que é o pacote **babel**, no preâmbulo:

  \usepackage[brazil]{babel}      Sumário, Figura, Tabela, data em português

MISSÃO: o relatório da horta tem os títulos como texto solto. Transforme
"Introdução", "O que plantamos" e "Próximos passos" em seções numeradas e ponha um
sumário em português no começo.

> dica: três coisas: seções no lugar dos títulos soltos, o comando do sumário logo depois do begin, e a língua no preâmbulo
> dica: o título vai dentro das chaves do comando de seção, e o número ele põe sozinho
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \usepackage[brazil]{babel}
> solucao: \begin{document}
> solucao: \tableofcontents
> solucao: \section{Introdução}
> solucao: A horta começou em março, num canteiro de dois metros atrás da lavanderia.
> solucao: \section{O que plantamos}
> solucao: Alface, cebolinha e manjericão, porque crescem rápido e todo mundo usa.
> solucao: \section{Próximos passos}
> solucao: Montar uma composteira com o resto da cozinha.
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
Introdução

A horta começou em março, num canteiro de dois metros atrás da lavanderia.

O que plantamos

Alface, cebolinha e manjericão, porque crescem rápido e todo mundo usa.

Próximos passos

Montar uma composteira com o resto da cozinha.
\end{document}
X
alvo <<'X'
\documentclass{article}
\usepackage[brazil]{babel}
\begin{document}
\tableofcontents
\section{Introdução}
A horta começou em março, num canteiro de dois metros atrás da lavanderia.
\section{O que plantamos}
Alface, cebolinha e manjericão, porque crescem rápido e todo mundo usa.
\section{Próximos passos}
Montar uma composteira com o resto da cozinha.
\end{document}
X
```

```check
compila
secao section "Introdução"
secao section "O que plantamos"
secao section "Próximos passos"
no_pdf "Sumário" "o sumário tem que existir e se chamar Sumário"
fora_do_pdf "Contents" "o sumário saiu em inglês: falta a língua do documento"
no_pdf "Montar uma composteira com o resto da cozinha."
```

## x1-erro · 300 · Não compila
> etapa: 1
> tipo: arrumar
> requer: latexmk, pdftotext

A lista de compras da semana não compila. Descubra por quê e arrume, sem mudar
o texto.

> tags: erro, log
> dica: rode `compilar`: ele mostra a linha do problema e o que o LaTeX não reconheceu
> dica: o erro diz que um ambiente não existe; compare o nome dele, letra por letra, com o do fim do arquivo
> solucao: sed -i 's/documnet/document/' main.tex

```setup
arq main.tex <<'X'
\documentclass{article}

\begin{documnet}
Lista de compras da semana: arroz, feijão, café, ovos e sabão em pó.

Quem for ao mercado guarda a nota fiscal no pote da geladeira.
\end{document}
X
alvo <<'X'
\documentclass{article}

\begin{document}
Lista de compras da semana: arroz, feijão, café, ovos e sabão em pó.

Quem for ao mercado guarda a nota fiscal no pote da geladeira.
\end{document}
X
```

```check
compila
no_pdf "Lista de compras da semana: arroz, feijão, café, ovos e sabão em pó."
no_pdf "Quem for ao mercado guarda a nota fiscal no pote da geladeira."
```

## x1-porcento · 400 · Metade da frase sumiu
> etapa: 1
> tipo: arrumar
> requer: latexmk, pdftotext

O cartaz da feira de trocas compila sem erro nenhum, mas as frases saem cortadas
no PDF. Compare com o `objetivo.pdf` e arrume.

> tags: especiais, comentario
> dica: compilou, então o LaTeX leu o arquivo de outro jeito: em que caractere exato cada frase para?
> dica: pro LaTeX esse sinal começa um comentário; veja `ficha especiais` (ou `ficha comentario`)
> solucao: sed -i 's/%/\\%/g' main.tex

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
Feira de trocas no sábado: livros e roupas com 50% de desconto para calouros.

Traga sacola e ganhe 10% a mais em créditos se trouxer mais de cinco itens.
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
Feira de trocas no sábado: livros e roupas com 50\% de desconto para calouros.

Traga sacola e ganhe 10\% a mais em créditos se trouxer mais de cinco itens.
\end{document}
X
```

```check
compila
no_pdf "Feira de trocas no sábado: livros e roupas com 50% de desconto para calouros."
no_pdf "Traga sacola e ganhe 10% a mais em créditos se trouxer mais de cinco itens."
```

## x1-preco · 450 · A conta da república
> etapa: 1
> tipo: arrumar
> requer: latexmk, pdftotext

O aviso da conta de luz e água não compila. Faça sair exatamente o texto do
`main.tex`, com cada símbolo no lugar.

> tags: especiais
> dica: rode `compilar` de novo a cada correção: cada símbolo especial dá um erro diferente
> dica: são quatro símbolos com função no LaTeX nesse texto; veja `ficha especiais`
> solucao: sed -i 's/#/\\#/; s/\$/\\$/g; s/&/\\\&/; s/_/\\_/' main.tex

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
Conta de outubro #2: luz R$ 180 & água R$ 95.

Pix para conta_republica, até dia 5.
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
Conta de outubro \#2: luz R\$ 180 \& água R\$ 95.

Pix para conta\_republica, até dia 5.
\end{document}
X
```

```check
compila
no_pdf "Conta de outubro #2: luz R$ 180 & água R$ 95."
no_pdf "Pix para conta"
no_pdf "republica, até dia 5."
# o \_ da fonte padrão é um traço desenhado: o pdftotext não lê, então confere no .tex
usou_tex 'conta\\_republica' "o nome da conta tem que sair com o _ (conta_republica)"
```

## x1-quebras · 500 · Chega de \\
> etapa: 1
> tipo: arrumar
> requer: latexmk, pdftotext

A ata da reunião usa `\\` no fim de cada frase pra "pular linha". No objetivo,
são três parágrafos de verdade, com recuo. Arrume do jeito do LaTeX.

> tags: paragrafo
> dica: o \\ quebra a linha mas continua no mesmo parágrafo; o que começa parágrafo novo no LaTeX?
> dica: tire as barras duplas e separe as frases com uma linha em branco
> solucao: sed -i 's/\\\\$/\n/' main.tex

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
Ata da reunião de domingo: estavam presentes seis dos oito moradores.\\
Ficou decidido que a faxina geral é no primeiro sábado do mês.\\
A geladeira será limpa toda sexta-feira, em rodízio por quarto.\\
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
Ata da reunião de domingo: estavam presentes seis dos oito moradores.

Ficou decidido que a faxina geral é no primeiro sábado do mês.

A geladeira será limpa toda sexta-feira, em rodízio por quarto.
\end{document}
X
```

```check
compila
nao_usou_tex '\\\\' "ainda tem \\\\ no texto: parágrafo é linha em branco"
paragrafos 3
no_pdf "Ata da reunião de domingo: estavam presentes seis dos oito moradores."
no_pdf "Ficou decidido que a faxina geral é no primeiro sábado do mês."
no_pdf "A geladeira será limpa toda sexta-feira, em rodízio por quarto."
```

## x1-escondido · 550 · Some do PDF, fica no arquivo
> etapa: 1
> tipo: fazer
> requer: latexmk, pdftotext

O aviso da festa vai pro mural, mas o parágrafo do **RASCUNHO** não pode sair no
PDF. Também não pode sumir do arquivo: semana que vem ele volta. Não apague nem
mude texto nenhum.

> tags: comentario
> dica: você quer que o LaTeX ignore umas linhas sem que elas saiam do arquivo
> dica: o sinal de comentário vale só até o fim da linha: o parágrafo tem mais de uma
> solucao: sed -i '/^RASCUNHO/,/23h\.$/s/^/% /' main.tex

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
Festa de fim de semestre: sábado, a partir das 19h, no quintal.

RASCUNHO: conferir com o síndico
se o som pode ir até as 23h.

Cada um traz um prato ou uma bebida.
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
Festa de fim de semestre: sábado, a partir das 19h, no quintal.

Cada um traz um prato ou uma bebida.
\end{document}
X
```

```check
compila
fora_do_pdf "RASCUNHO" "o rascunho ainda sai no PDF"
fora_do_pdf "se o som pode ir" "metade do rascunho ainda sai no PDF"
grep -qF "RASCUNHO: conferir com o síndico" main.tex && grep -qF "se o som pode ir até as 23h." main.tex \
  || falha "o texto do rascunho tem que continuar no arquivo, igual"
no_pdf "Festa de fim de semestre: sábado, a partir das 19h, no quintal."
no_pdf "Cada um traz um prato ou uma bebida."
```

## x1-sumario · 600 · Sumário de Portugal
> etapa: 1
> tipo: arrumar
> requer: latexmk, pdftotext

O sumário do trabalho saiu com o título "Conteúdo". A professora quer
**Sumário**, como no `objetivo.pdf`. O documento já está em português... ou quase.

> tags: babel, sumario
> dica: as palavras fixas (o título do sumário, "Figura", a data) vêm da língua escolhida no babel
> dica: o português de Portugal e o do Brasil são línguas diferentes pro babel; veja `ficha babel`
> solucao: sed -i 's/\[portuguese\]/[brazil]/' main.tex

```setup
arq main.tex <<'X'
\documentclass{article}
\usepackage[portuguese]{babel}
\begin{document}
\tableofcontents
\section{Introdução}
A compostagem doméstica reduz o lixo orgânico da casa pela metade.
\section{Método}
Um balde com furos, serragem e restos de verdura, revirado toda semana.
\section{Resultados}
Em dois meses, o adubo foi para os vasos da varanda.
\end{document}
X
alvo <<'X'
\documentclass{article}
\usepackage[brazil]{babel}
\begin{document}
\tableofcontents
\section{Introdução}
A compostagem doméstica reduz o lixo orgânico da casa pela metade.
\section{Método}
Um balde com furos, serragem e restos de verdura, revirado toda semana.
\section{Resultados}
Em dois meses, o adubo foi para os vasos da varanda.
\end{document}
X
```

```check
compila
no_pdf "Sumário" "o sumário tem que se chamar Sumário"
fora_do_pdf "Conteúdo" "ainda saiu Conteúdo: é o nome em Portugal"
fora_do_pdf "Contents" "saiu em inglês: o babel sumiu"
secao section "Método"
no_pdf "Em dois meses, o adubo foi para os vasos da varanda."
```

## x1-secoes · 650 · Negrito não é seção
> etapa: 1
> tipo: arrumar
> requer: latexmk, pdftotext

A proposta da escala de louça tem títulos feitos à mão, com negrito e número
digitado. No PDF até parece certo, mas não entra em sumário nenhum e não renumera
quando a ordem muda. Faça como no `objetivo.pdf`: seções de verdade, mesmos títulos.

> tags: secao
> dica: quem decide fonte, tamanho e número de um título é o comando de seção; o seu trabalho é só dizer que aquilo é um título
> dica: o número também sai do título: a seção numera sozinha
> solucao: sed -i -E 's/^\\textbf\{\\large [0-9]+\. (.*)\}$/\\section{\1}/' main.tex

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
\textbf{\large 1. Introdução}

A república tem oito moradores e uma pia só.

\textbf{\large 2. O problema}

A louça acumula no fim de semana e ninguém sabe de quem é a vez.

\textbf{\large 3. Proposta}

Uma escala fixa, colada na geladeira, que roda toda segunda-feira.
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
\section{Introdução}

A república tem oito moradores e uma pia só.

\section{O problema}

A louça acumula no fim de semana e ninguém sabe de quem é a vez.

\section{Proposta}

Uma escala fixa, colada na geladeira, que roda toda segunda-feira.
\end{document}
X
```

```check
compila
nao_usou_tex '\\textbf' "ainda tem \\textbf: o título é a seção que formata"
nao_usou_tex '\\section\*?\{[0-9]' "o número vai embora do título: a seção numera sozinha"
secao section "Introdução"
secao section "O problema"
secao section "Proposta"
no_pdf "Uma escala fixa, colada na geladeira, que roda toda segunda-feira."
```

## x1-a4 · 700 · Folha errada
> etapa: 1
> tipo: arrumar
> requer: latexmk, pdftotext

A coordenação pede **folha A4 e letra 12**, e o arquivo veio de um modelo
americano. Tem que dar certo em qualquer computador: em alguns, a folha padrão da
instalação é a carta americana (letter), em outros é a A4.

> tags: classe, geometry
> dica: são duas coisas diferentes: o tamanho da letra é opção da classe, mas a folha do PDF é mais teimosa
> dica: veja `ficha documentclass` e `ficha geometry`: um pacote garante a folha em qualquer máquina
> solucao: sed -i 's/\[letterpaper,10pt\]/[a4paper,12pt]/' main.tex
> solucao: sed -i 's/^\\begin{document}/\\usepackage[a4paper]{geometry}\n&/' main.tex

```setup
arq main.tex <<'X'
\documentclass[letterpaper,10pt]{article}
\begin{document}
Relatório de estágio: primeira semana no viveiro de mudas da faculdade.
\end{document}
X
alvo <<'X'
\documentclass[a4paper,12pt]{article}
\usepackage[a4paper]{geometry}
\begin{document}
Relatório de estágio: primeira semana no viveiro de mudas da faculdade.
\end{document}
X
```

```check
compila
nao_usou_tex 'letterpaper' "ainda tem letterpaper no arquivo"
carregou size12.clo "a letra não está em 12pt"
usou_tex '\\usepackage(\[[^]]*\])?\{geometry\}' "sem o pacote geometry a folha depende da instalação (veja a ficha geometry)"
papel a4 "a folha do PDF não saiu A4"
no_pdf "Relatório de estágio: primeira semana no viveiro de mudas da faculdade."
```

## x1-agradecimentos · 750 · Sem número, mas no sumário
> etapa: 1
> tipo: arrumar
> requer: latexmk, pdftotext

No relatório, **Agradecimentos** saiu como seção 3. Pela norma, ele não leva
número, mas tem que continuar aparecendo no sumário, como no `objetivo.pdf`.

> tags: secao, sumario
> dica: a versão com estrela da seção tira o número, mas tira também do sumário
> dica: tem um comando que escreve uma linha no sumário à mão; veja `ficha section`
> solucao: sed -i 's/^\\section{Agradecimentos}/\\section*{Agradecimentos}\n\\addcontentsline{toc}{section}{Agradecimentos}/' main.tex

```setup
arq main.tex <<'X'
\documentclass{article}
\usepackage[brazil]{babel}
\begin{document}
\tableofcontents
\section{Introdução}
O viveiro produz mudas nativas para a recuperação da mata ciliar do campus.
\section{Atividades}
Semeadura, repicagem e controle da irrigação nas bancadas.
\section{Agradecimentos}
À equipe do viveiro, pela paciência com as perguntas.
\end{document}
X
alvo <<'X'
\documentclass{article}
\usepackage[brazil]{babel}
\begin{document}
\tableofcontents
\section{Introdução}
O viveiro produz mudas nativas para a recuperação da mata ciliar do campus.
\section{Atividades}
Semeadura, repicagem e controle da irrigação nas bancadas.
\section*{Agradecimentos}
\addcontentsline{toc}{section}{Agradecimentos}
À equipe do viveiro, pela paciência com as perguntas.
\end{document}
X
```

```check
compila
grep -F '\numberline {' "$AUX" | grep -qF '}Agradecimentos}' && falha "Agradecimentos ainda tem número"
secao section "Agradecimentos" sem "Agradecimentos sumiu do sumário"
secao section "Atividades"
no_pdf "À equipe do viveiro, pela paciência com as perguntas."
```
