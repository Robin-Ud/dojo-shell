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
> fichas: documentclass, geometry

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

## x2-a · Ênfase
> etapa: 2
> tipo: fazer
> requer: latexmk, pdftotext, pdftohtml
> fichas: emph, textbf

No papel, quem grita usa MAIÚSCULA. Na tipografia, o destaque é o **itálico**, e
no LaTeX você não escolhe o itálico: diz que aquilo é **ênfase**.

  \emph{na sexta}         ênfase: o LaTeX decide a forma (aqui, itálico)
  \textit{Mentha}         itálico, porque sim (convenção, não destaque)
  \textbf{Aviso:}         negrito

A diferença aparece dentro de um trecho que já é itálico: o `\emph` volta pro
**reto**, pra continuar se destacando. O `\textit` continua itálico e a palavra
some no meio.

  \textit{Regue cedo, \emph{nunca} no sol.}      → Regue cedo, nunca no sol.
                                                   (itálico)  (reto) (itálico)

Regra de bolso: `\emph` pra destaque, `\textit`/`\textbf` quando a forma é a
convenção (nome científico, rótulo).

MISSÃO: o aviso da geladeira grita em maiúscula. Deixe como no `objetivo.pdf`:
"Aviso:" em negrito, e as palavras gritadas em minúscula, com ênfase.

> dica: são duas coisas: o rótulo do começo muda de forma, e as palavras gritadas viram destaque
> dica: o rótulo é negrito porque sim; o destaque é ênfase, e o comando da ênfase não diz "itálico"
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \begin{document}
> solucao: \textbf{Aviso:} a geladeira será desligada \emph{na sexta} para o degelo.
> solucao: Tire \emph{tudo} que for seu até quinta à noite.
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
AVISO: a geladeira será desligada NA SEXTA para o degelo.
Tire TUDO que for seu até quinta à noite.
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
\textbf{Aviso:} a geladeira será desligada \emph{na sexta} para o degelo.
Tire \emph{tudo} que for seu até quinta à noite.
\end{document}
X
```

```check
compila
fora_do_pdf "NA SEXTA" "ainda tem maiúscula gritando"
fora_do_pdf "TUDO" "ainda tem maiúscula gritando"
fonte "Aviso:" negrito
fonte "na sexta" italico
fonte "tudo" italico
fonte "para o degelo." reto "só as palavras destacadas mudam: o resto fica reto"
usou_tex '\\emph\{' "o destaque é ênfase: veja ficha emph"
```

## x2-b · Listas
> etapa: 2
> tipo: fazer
> requer: latexmk, pdftotext
> fichas: itemize, enumerate

Lista é um **ambiente**: abre com `\begin`, fecha com `\end`, e cada coisa
começa com `\item`.

  \begin{itemize}             • Sacolas
  \item Sacolas               • Troco
  \item Troco
  \end{itemize}

  \begin{enumerate}           1. Estender a lona
  \item Estender a lona       2. Montar a banca
  \item Montar a banca
  \end{enumerate}

`itemize` põe marcador; `enumerate` numera sozinho, e o número se ajeita quando
você insere ou tira um item. Lista dentro de lista também vale: o `\begin` vai
dentro de um `\item`, e o marcador de dentro muda sozinho (• vira –, 1. vira (a)).

O que não é lista: "- item" ou "1)" digitados. Pro LaTeX isso é texto corrido,
e sem linha em branco ele junta tudo num parágrafo só.

MISSÃO: o recado da feira está em texto corrido. Faça como no `objetivo.pdf`: o
que levar numa lista com marcador, a montagem numa lista numerada (um item por
coisa, com inicial maiúscula).

> dica: o que levar não tem ordem; a montagem tem: são dois tipos de lista
> dica: cada coisa da lista começa com o mesmo comando, e a frase que apresenta a lista fica fora dela
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \begin{document}
> solucao: Para a feira de trocas, levar:
> solucao: \begin{itemize}
> solucao: \item Sacolas
> solucao: \item Banca dobrável
> solucao: \item Troco
> solucao: \end{itemize}
> solucao: Montagem, nesta ordem:
> solucao: \begin{enumerate}
> solucao: \item Estender a lona
> solucao: \item Montar a banca
> solucao: \item Pendurar os cartazes
> solucao: \end{enumerate}
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
Para a feira de trocas, levar: sacolas, banca dobrável e troco.

Montagem, nesta ordem: estender a lona, montar a banca, pendurar os cartazes.
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
Para a feira de trocas, levar:
\begin{itemize}
\item Sacolas
\item Banca dobrável
\item Troco
\end{itemize}
Montagem, nesta ordem:
\begin{enumerate}
\item Estender a lona
\item Montar a banca
\item Pendurar os cartazes
\end{enumerate}
\end{document}
X
```

```check
compila
usou_tex '\\begin\{itemize\}' "falta a lista com marcador"
usou_tex '\\begin\{enumerate\}' "falta a lista numerada"
[ "$(_pdftxt | grep -o '•' | wc -l)" = 3 ] || falha "a lista com marcador tem que ter 3 itens"
no_pdf "Banca dobrável"
no_pdf "1. Estender a lona" "a montagem tem que sair numerada: 1. Estender a lona"
no_pdf "3. Pendurar os cartazes"
```

## x2-c · Aspas e traços
> etapa: 2
> tipo: fazer
> requer: latexmk, pdftotext
> fichas: aspas, tracos, til

O teclado tem uma aspa só, reta. A tipografia tem duas, curvas: a que abre e a
que fecha. No LaTeX:

  ``traga uma coisa''      → “traga uma coisa”    (dois acentos graves, dois apóstrofos)
  "traga uma coisa"        → ”traga uma coisa”    (a reta sai "fechando" dos dois lados)

Traço também são três, e o LaTeX monta juntando hífens:

  guarda-chuva     -     hífen
  9--12h           --    meia-risca: intervalo (9–12h, p. 3–5)
  outono --- e     ---   travessão: aposto, diálogo (—)

De brinde, sem missão aqui: o `~` é um espaço que **não quebra** a linha
(`R\$~30`, `Fig.~2`). Ele volta num puzzle mais à frente.

MISSÃO: o aviso da feira tem aspas retas e o mesmo hífen fazendo papel de
travessão e de intervalo. Deixe como no `objetivo.pdf`.

> dica: são três consertos: as aspas, o aposto (o trecho entre dois traços) e o intervalo de horas; o guarda-chuva fica como está
> dica: a aspa que abre e a que fecha se digitam diferente, e o traço maior se monta juntando hífens; veja `ficha aspas` e `ficha tracos`
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \begin{document}
> solucao: A feira de trocas --- a de outono --- funciona das 9--12h, no quintal. A regra é
> solucao: simples: ``traga uma coisa, leve uma coisa''. Se chover, traga guarda-chuva.
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
A feira de trocas - a de outono - funciona das 9-12h, no quintal. A regra é
simples: "traga uma coisa, leve uma coisa". Se chover, traga guarda-chuva.
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
A feira de trocas --- a de outono --- funciona das 9--12h, no quintal. A regra é
simples: ``traga uma coisa, leve uma coisa''. Se chover, traga guarda-chuva.
\end{document}
X
```

```check
compila
nao_usou_tex '"' "ainda tem aspa reta no .tex"
no_pdf "“traga uma coisa, leve uma coisa”" "as aspas têm que abrir “ e fechar ”"
_pdftxt | grep -qE 'trocas ?— ?a de outono ?— ?funciona' || falha "o aposto (a de outono) vai entre travessões (—)"
no_pdf "das 9–12h" "intervalo é meia-risca (–), não hífen"
```

## x2-d · O bloco do título
> etapa: 2
> tipo: fazer
> requer: latexmk, pdftotext
> fichas: maketitle

O título não se monta com negrito e `\\`. Você diz o que é cada coisa no
preâmbulo (antes do `\begin{document}`) e pede o bloco com `\maketitle`:

  \title{Feira de trocas}
  \author{Comissão da república}
  \date{10 de maio de 2026}       sem \date, sai a data de hoje
  \begin{document}
  \maketitle

`\title`, `\author` e `\date` só guardam a informação. Quem põe no PDF é o
`\maketitle`, no lugar onde ele estiver.

MISSÃO: no convite da feira, título, autor e data são linhas soltas no corpo.
Faça um bloco de título de verdade, como no `objetivo.pdf`.

> dica: título, autor e data são informações do documento, não texto do corpo: elas moram antes do começo do documento, e as linhas soltas saem
> dica: veja `ficha maketitle`: três comandos guardam as informações e um quarto monta o bloco
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \title{Feira de trocas --- edição de outono}
> solucao: \author{Comissão da república}
> solucao: \date{10 de maio de 2026}
> solucao: \begin{document}
> solucao: \maketitle
> solucao: A regra é simples: ``traga uma coisa, leve uma coisa''. Funciona das 9--12h, no quintal.
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
Feira de trocas --- edição de outono

Comissão da república

10 de maio de 2026

A regra é simples: ``traga uma coisa, leve uma coisa''. Funciona das 9--12h, no quintal.
\end{document}
X
alvo <<'X'
\documentclass{article}
\title{Feira de trocas --- edição de outono}
\author{Comissão da república}
\date{10 de maio de 2026}
\begin{document}
\maketitle
A regra é simples: ``traga uma coisa, leve uma coisa''. Funciona das 9--12h, no quintal.
\end{document}
X
```

```check
compila
usou_tex '\\title\{' "falta dizer qual é o título (\\title, antes do \\begin{document})"
usou_tex '\\author\{' "falta dizer quem escreve (\\author)"
usou_tex '\\date\{' "sem \\date, o bloco sai com a data de hoje"
usou_tex '\\maketitle' "\\title, \\author e \\date só guardam: quem monta o bloco no PDF é o \\maketitle"
[ "$(_pdftxt | grep -oE 'Feira de trocas ?— ?edição de outono' | wc -l)" = 1 ] \
  || falha "o título (Feira de trocas — edição de outono) tem que sair uma vez, no bloco: as linhas soltas do corpo saem"
for s in 'Comissão da república' '10 de maio de 2026'; do
  [ "$(_pdftxt | grep -oF "$s" | wc -l)" = 1 ] || falha "\"$s\" tem que sair uma vez, no bloco do título: as linhas soltas do corpo saem"
done
no_pdf "A regra é simples: “traga uma coisa, leve uma coisa”. Funciona das 9–12h, no quintal."
```

## x2-erro · 400 · A lista que não compila
> etapa: 2
> tipo: arrumar
> requer: latexmk, pdftotext

A lista do material da faxina não compila. Leia o erro e arrume, sem mudar o
texto.

> tags: erro, lista
> dica: rode `compilar` e leia a mensagem inteira: o próprio LaTeX sugere o que está faltando
> dica: dentro de uma lista, cada coisa começa com um comando; veja `ficha itemize`
> solucao: sed -i '/^\\begin{itemize}/,/^\\end{itemize}/{/^\\/!s/^/\\item /}' main.tex

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
Material da faxina geral:
\begin{itemize}
Vassoura e rodo
Balde e pano de chão
Água sanitária
\end{itemize}
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
Material da faxina geral:
\begin{itemize}
\item Vassoura e rodo
\item Balde e pano de chão
\item Água sanitária
\end{itemize}
\end{document}
X
```

```check
compila
[ "$(_pdftxt | grep -o '•' | wc -l)" = 3 ] || falha "a lista tem que ter 3 itens, um por linha"
no_pdf "Vassoura e rodo"
no_pdf "Balde e pano de chão"
no_pdf "Água sanitária"
```

## x2-italico · 450 · Nome científico
> etapa: 2
> tipo: fazer
> requer: latexmk, pdftotext, pdftohtml

O texto do canteiro novo vai pro relatório da horta, e nome científico tem regra:
**gênero e espécie em itálico**, o resto do texto normal. Deixe como no
`objetivo.pdf`.

> tags: enfase, fonte
> dica: só os nomes em latim mudam de forma; o parêntese e o resto da frase ficam como estão
> dica: aqui a forma é convenção, não destaque; veja `ficha textbf` (e a `ficha emph`, pra saber a diferença)
> solucao: sed -i -E 's/(Mentha spicata|Ocimum basilicum)/\\textit{\1}/' main.tex

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
No canteiro novo, a hortelã (Mentha spicata) fica longe do manjericão
(Ocimum basilicum): ela se espalha pela raiz e toma o espaço dos outros.
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
No canteiro novo, a hortelã (\textit{Mentha spicata}) fica longe do manjericão
(\textit{Ocimum basilicum}): ela se espalha pela raiz e toma o espaço dos outros.
\end{document}
X
```

```check
compila
fonte "Mentha spicata" italico
fonte "Ocimum basilicum" italico
fonte "se espalha pela raiz" reto "só o nome científico vai em itálico"
fonte "No canteiro novo, a hortelã" reto "só o nome científico vai em itálico"
```

## x2-aspas · 500 · Aspas que só fecham
> etapa: 2
> tipo: arrumar
> requer: latexmk, pdftotext

Os lemas da cozinha saíram no PDF com as duas aspas iguais, as duas "fechando".
Arrume pra abrirem e fecharem como no `objetivo.pdf`.

> tags: aspas
> dica: olhe de perto as aspas do objetivo: a de abrir e a de fechar são desenhos diferentes, e a do teclado é uma só
> dica: o LaTeX tem um jeito de digitar a aspa que abre e outro pra que fecha; veja `ficha aspas`
> solucao: sed -i -E "s/\"([^\"]*)\"/\`\`\1''/g" main.tex

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
O lema da cozinha é "quem cozinha não lava". Na semana de prova,
vale o "cada um por si".
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
O lema da cozinha é ``quem cozinha não lava''. Na semana de prova,
vale o ``cada um por si''.
\end{document}
X
```

```check
compila
nao_usou_tex '"' "ainda tem aspa reta no .tex"
no_pdf "“quem cozinha não lava”" "as aspas têm que abrir “ e fechar ”"
no_pdf "“cada um por si”" "as aspas têm que abrir “ e fechar ”"
```

## x2-lista · 550 · Tracinho não é lista
> etapa: 2
> tipo: arrumar
> requer: latexmk, pdftotext

A lista da vaquinha do churrasco foi digitada com tracinho e saiu tudo emendado
numa linha. Faça como no `objetivo.pdf`: uma lista de verdade.

> tags: lista
> dica: compare o arquivo com o PDF: as quebras de linha que você vê no .tex sumiram, porque pro LaTeX aquilo é um parágrafo
> dica: lista com marcador é um ambiente, e o marcador sai sozinho; o tracinho digitado vai embora
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \begin{document}
> solucao: Lista da vaquinha do churrasco:
> solucao: \begin{itemize}
> solucao: \item Carvão
> solucao: \item Pão de alho
> solucao: \item Linguiça
> solucao: \item Gelo
> solucao: \end{itemize}
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
Lista da vaquinha do churrasco:
- Carvão
- Pão de alho
- Linguiça
- Gelo
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
Lista da vaquinha do churrasco:
\begin{itemize}
\item Carvão
\item Pão de alho
\item Linguiça
\item Gelo
\end{itemize}
\end{document}
X
```

```check
compila
usou_tex '\\begin\{itemize\}' "ainda não é uma lista de verdade"
nao_usou_tex '^[[:space:]]*(\\item[[:space:]]*)?-[[:space:]]' "ainda tem tracinho digitado: o marcador sai sozinho"
[ "$(_pdftxt | grep -o '•' | wc -l)" = 4 ] || falha "a lista tem que ter 4 itens"
no_pdf "Pão de alho"
no_pdf "Linguiça"
```

## x2-tracos · 600 · Três traços
> etapa: 2
> tipo: arrumar
> requer: latexmk, pdftotext

O aviso do mutirão usa o mesmo tracinho pra tudo. No `objetivo.pdf`, cada traço
tem o tamanho da sua função. Arrume.

> tags: tracos
> dica: o objetivo tem três tamanhos de traço; ache, pra cada traço do arquivo, qual é a função dele ali
> dica: o LaTeX monta os traços maiores juntando hífens; veja `ficha tracos`
> solucao: sed -i 's/8-11h/8--11h/; s/3-5/3--5/; s/ - / --- /g' main.tex

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
Mutirão da horta: sábado, das 8-11h. O passo a passo está nas páginas 3-5
do caderno de campo.

A composteira - que já tem dois anos - precisa de uma tampa nova. Traga
luva e guarda-chuva.
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
Mutirão da horta: sábado, das 8--11h. O passo a passo está nas páginas 3--5
do caderno de campo.

A composteira --- que já tem dois anos --- precisa de uma tampa nova. Traga
luva e guarda-chuva.
\end{document}
X
```

```check
compila
no_pdf "das 8–11h" "intervalo de horas é meia-risca (–)"
no_pdf "páginas 3–5" "intervalo de páginas é meia-risca (–)"
no_pdf "composteira — que já tem dois anos — precisa" "o aposto vai entre travessões (—)"
no_pdf "guarda-chuva" "guarda-chuva é palavra composta: hífen"
```

## x2-numerada · 650 · Passo que faltou
> etapa: 2
> tipo: arrumar
> requer: latexmk, pdftotext

No passo a passo de trocar o botijão faltou um passo, logo depois de soltar a
mangueira: **Confira se o anel de borracha do regulador está inteiro.** Ponha
ele no lugar, como no `objetivo.pdf`, de um jeito que da próxima vez ninguém
precise renumerar nada à mão.

> tags: lista
> dica: se os números estão digitados, inserir um passo obriga a mexer em todos os de baixo; quem pode numerar por você?
> dica: veja `ficha enumerate`: os números digitados saem, e cada passo vira um item
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \begin{document}
> solucao: Como trocar o botijão:
> solucao: \begin{enumerate}
> solucao: \item Feche o registro do botijão vazio.
> solucao: \item Solte a mangueira girando a borboleta.
> solucao: \item Confira se o anel de borracha do regulador está inteiro.
> solucao: \item Encaixe o regulador no botijão cheio.
> solucao: \item Abra o registro devagar e passe espuma de sabão na conexão.
> solucao: \end{enumerate}
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
Como trocar o botijão:

1) Feche o registro do botijão vazio.

2) Solte a mangueira girando a borboleta.

3) Encaixe o regulador no botijão cheio.

4) Abra o registro devagar e passe espuma de sabão na conexão.
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
Como trocar o botijão:
\begin{enumerate}
\item Feche o registro do botijão vazio.
\item Solte a mangueira girando a borboleta.
\item Confira se o anel de borracha do regulador está inteiro.
\item Encaixe o regulador no botijão cheio.
\item Abra o registro devagar e passe espuma de sabão na conexão.
\end{enumerate}
\end{document}
X
```

```check
compila
usou_tex '\\begin\{enumerate\}' "os números ainda são digitados: quem numera sozinho é a lista numerada"
nao_usou_tex '^[[:space:]]*(\\item[[:space:]]*)?[0-9]+[).]' "ainda tem número digitado no .tex"
no_pdf "1. Feche o registro do botijão vazio."
no_pdf "3. Confira se o anel de borracha do regulador está inteiro." "o passo novo tem que ser o 3"
no_pdf "4. Encaixe o regulador no botijão cheio."
no_pdf "5. Abra o registro devagar e passe espuma de sabão na conexão."
```

## x2-titulo · 700 · Data que muda sozinha
> etapa: 2
> tipo: arrumar
> requer: latexmk, pdftotext

O título do relatório foi montado à mão, com negrito e `\\`, e a data é o
`\today`: cada vez que alguém compila, o relatório "fica" de um dia diferente.
Faça como no `objetivo.pdf`: título de verdade, com a data do relatório fixa,
**15 de março de 2026**.

> tags: titulo
> dica: título, autor e data são informações do documento: o lugar delas é o preâmbulo, e um comando só monta o bloco
> dica: sem dizer a data, o bloco do título usa a de hoje; veja `ficha maketitle`
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \title{Relatório da horta comunitária}
> solucao: \author{Comissão da horta}
> solucao: \date{15 de março de 2026}
> solucao: \begin{document}
> solucao: \maketitle
> solucao: O canteiro de ervas rendeu doze maços de cebolinha no primeiro mês.
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
\begin{center}
{\Large\textbf{Relatório da horta comunitária}}\\
Comissão da horta\\
\today
\end{center}
O canteiro de ervas rendeu doze maços de cebolinha no primeiro mês.
\end{document}
X
alvo <<'X'
\documentclass{article}
\title{Relatório da horta comunitária}
\author{Comissão da horta}
\date{15 de março de 2026}
\begin{document}
\maketitle
O canteiro de ervas rendeu doze maços de cebolinha no primeiro mês.
\end{document}
X
```

```check
compila
nao_usou_tex '\\today' "ainda tem \\today: a data muda a cada compilação"
nao_usou_tex '\\(textbf|Large|begin\{center\})' "o título ainda está montado à mão (negrito, tamanho, center)"
usou_tex '\\maketitle' "o bloco do título é o \\maketitle"
usou_tex '\\title\{' "falta o \\title"
usou_tex '\\author\{' "falta o \\author"
no_pdf "Relatório da horta comunitária"
no_pdf "Comissão da horta"
no_pdf "15 de março de 2026" "a data tem que ser 15 de março de 2026"
no_pdf "O canteiro de ervas rendeu doze maços de cebolinha no primeiro mês."
```

## x2-til · 750 · O número desgarrado
> etapa: 2
> tipo: arrumar
> requer: latexmk, pdftotext

O aviso da reforma sai em duas colunas pro mural, e no PDF o "Fig." ficou no fim
de uma linha e o "2" desceu pra outra. Nenhum número pode se separar de quem ele
acompanha: **R$ 30**, **sala 12** e **Fig. 2** ficam sempre juntos, quebre a
linha onde quebrar (a coluna é estreita: mexeu no texto, a quebra muda). Não mude
o texto.

> tags: espaco
> dica: o espaço comum é um lugar onde o LaTeX pode quebrar a linha; você quer um espaço onde ele não possa
> dica: veja `ficha til`: o mesmo conserto vale pros três
> solucao: sed -i 's/R\\\$ 30/R\\$~30/; s/sala 12/sala~12/; s/Fig\. 2/Fig.~2/' main.tex

```setup
arq main.tex <<'X'
\documentclass[twocolumn]{article}
\begin{document}
A vaquinha da reforma do quintal ficou em R\$ 30
por morador, pagos até o fim do mês. A planta do quintal novo está pendurada na sala 12
do bloco de engenharia, e o orçamento detalhado aparece na Fig. 2 do relatório
que circulou no grupo.
\end{document}
X
alvo <<'X'
\documentclass[twocolumn]{article}
\begin{document}
A vaquinha da reforma do quintal ficou em R\$~30
por morador, pagos até o fim do mês. A planta do quintal novo está pendurada na sala~12
do bloco de engenharia, e o orçamento detalhado aparece na Fig.~2 do relatório
que circulou no grupo.
\end{document}
X
```

```check
compila
usou_tex 'R\\\$~30' "R\$ e 30 ainda podem se separar"
usou_tex 'sala~12' "sala e 12 ainda podem se separar"
usou_tex 'Fig\.~2' "Fig. e 2 ainda podem se separar"
pdftotext -enc UTF-8 "$PDF" - | grep -qE '(R\$|sala|Fig\.)[[:space:]]*$' && falha "ainda tem número separado na quebra de linha"
no_pdf "por morador, pagos até o fim do mês."
no_pdf "do relatório que circulou no grupo."
```

## x2-aninhada · 800 · Lista dentro de lista
> etapa: 2
> tipo: arrumar
> requer: latexmk, pdftotext

Na escala da faxina, as tarefas de cada cômodo foram digitadas com "(a)" e "(b)"
como se fossem itens soltos, e a numeração dos cômodos ficou 1, 4. Faça como no
`objetivo.pdf`: cômodos numerados, tarefas de cada cômodo numa lista de dentro.
Sem letra digitada.

> tags: lista
> dica: as tarefas são parte do cômodo: a lista delas mora dentro do item do cômodo
> dica: uma lista numerada dentro de outra troca 1. por (a) sozinha; veja `ficha enumerate`
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \begin{document}
> solucao: Escala da faxina de sábado:
> solucao: \begin{enumerate}
> solucao: \item Cozinha
> solucao:   \begin{enumerate}
> solucao:   \item Lavar a louça acumulada
> solucao:   \item Limpar o fogão
> solucao:   \end{enumerate}
> solucao: \item Banheiro
> solucao:   \begin{enumerate}
> solucao:   \item Esfregar o box
> solucao:   \item Trocar as toalhas
> solucao:   \end{enumerate}
> solucao: \end{enumerate}
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
Escala da faxina de sábado:
\begin{enumerate}
\item Cozinha
\item (a) Lavar a louça acumulada
\item (b) Limpar o fogão
\item Banheiro
\item (a) Esfregar o box
\item (b) Trocar as toalhas
\end{enumerate}
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
Escala da faxina de sábado:
\begin{enumerate}
\item Cozinha
  \begin{enumerate}
  \item Lavar a louça acumulada
  \item Limpar o fogão
  \end{enumerate}
\item Banheiro
  \begin{enumerate}
  \item Esfregar o box
  \item Trocar as toalhas
  \end{enumerate}
\end{enumerate}
\end{document}
X
```

```check
compila
nao_usou_tex '\((a|b)\)' "ainda tem letra digitada: a lista de dentro põe (a) e (b) sozinha"
[ "$(_tex | grep -c '\\begin{enumerate}')" -ge 3 ] || falha "cada cômodo precisa da sua lista de tarefas, dentro do item dele"
no_pdf "1. Cozinha (a) Lavar a louça acumulada (b) Limpar o fogão 2. Banheiro (a) Esfregar o box (b) Trocar as toalhas" \
  "não saiu como no objetivo: 1. Cozinha (a) (b) 2. Banheiro (a) (b)"
```

## x2-emph-dentro · 850 · A palavra que sumiu
> etapa: 2
> tipo: arrumar
> requer: latexmk, pdftotext, pdftohtml

No caderno da horta, o **nunca** estava sublinhado com força. Na citação do
relatório, inclinada, ele sumiu no meio do resto. Faça a palavra se destacar como
no `objetivo.pdf`, sem escolher a forma da letra à mão: diga que é destaque e
deixe o LaTeX decidir.

> tags: enfase, fonte
> dica: o comando da palavra diz "itálico", e itálico dentro de itálico não muda nada; qual comando diz "destaque" em vez de uma forma?
> dica: veja `ficha emph`: o que ele faz dentro de um trecho que já está inclinado
> solucao: sed -i 's/\\textit{nunca}/\\emph{nunca}/' main.tex

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
Na primeira página do caderno da horta, alguém escreveu:

\textit{Regue de manhã cedo ou no fim da tarde, \textit{nunca} no sol forte,
e não deixe a mangueira no chão.}
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
Na primeira página do caderno da horta, alguém escreveu:

\textit{Regue de manhã cedo ou no fim da tarde, \emph{nunca} no sol forte,
e não deixe a mangueira no chão.}
\end{document}
X
```

```check
compila
nao_usou_tex '\\(textup|upshape|textrm|textnormal|rmfamily)' "você escolheu a forma à mão: diga que é destaque e deixe o LaTeX decidir"
fonte "nunca" reto "o nunca ainda some no meio do itálico"
fonte "Regue de manhã cedo ou no fim da tarde," italico "a citação tem que continuar em itálico"
fonte "e não deixe a mangueira no chão." italico "a citação tem que continuar em itálico"
fonte "Na primeira página do caderno da horta" reto
```

## x3-a · Conta no meio do texto
> etapa: 3
> tipo: fazer
> requer: latexmk, pdftotext, pdftohtml
> fichas: math, textmath

Conta digitada com as teclas do teclado não é conta: é texto que **parece**
conta. O `x` da multiplicação é a letra x, e o espaço em volta do `=` é o que
você digitou. Fórmula se escreve no **modo matemático**, e lá dentro o LaTeX
decide a fonte e o espaçamento de cada símbolo.

  A conta foi $4 \times 30 = 120$ reais.    inline: no meio da frase
  \[ 4 \times 30 = 120 \]                   display: destacada, numa linha só

Lá dentro, letra é variável: fica itálica e com espaço de multiplicação entre
uma e outra. Por isso a unidade e a palavra ficam **fora** da fórmula — `$30
kg$` sai como 30 vezes k vezes g, torto e em itálico.

  núcleo do erro:  $120 reais$      →  120reais    (itálico, espaço de produto)
  jeito certo:     $120$ reais      →  120 reais

MISSÃO: o aviso do gás tem a conta digitada em texto puro. Deixe como no
`objetivo.pdf`: a conta no meio da frase em modo matemático (com sinal de
multiplicação de verdade), o total do rateio destacado numa linha sozinha, e as
palavras fora da fórmula.

> dica: a conta precisa dizer onde começa e onde acaba; e a palavra "reais" não é parte dela
> dica: o sinal de vezes é um comando, não a letra x; a linha destacada se abre e fecha diferente da que fica no meio da frase (veja `ficha math`)
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \begin{document}
> solucao: O gás do mês saiu por $4 \times 30 = 120$ reais, e somos 4 na casa.
> solucao: \[ 120 \div 4 = 30 \]
> solucao: Cada um deixa a parte na caixinha da cozinha até o dia 10.
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
O gás do mês saiu por 4 x 30 = 120 reais, e somos 4 na casa.

120 / 4 = 30

Cada um deixa a parte na caixinha da cozinha até o dia 10.
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
O gás do mês saiu por $4 \times 30 = 120$ reais, e somos 4 na casa.
\[ 120 \div 4 = 30 \]
Cada um deixa a parte na caixinha da cozinha até o dia 10.
\end{document}
X
```

```check
compila
usou_tex '\\times' "o sinal de vezes é um comando; a letra x não é sinal de nada"
no_pdf "4 × 30 = 120 reais" "a conta do meio da frase tem que sair com o sinal de vezes de verdade"
no_pdf "120 ÷ 4 = 30" "a conta do rateio tem que sair destacada, numa linha só"
fonte "reais" reto "o \"reais\" ficou dentro da fórmula: lá dentro a palavra vira variáveis em itálico"
no_pdf "Cada um deixa a parte na caixinha da cozinha até o dia 10."
```

## x3-b · Frações, índices e raiz
> etapa: 3
> tipo: fazer
> requer: latexmk, pdftotext
> fichas: frac, indices, sqrt

Três comandos que resolvem quase toda conta de relatório:

  $\frac{1}{3}$        fração de verdade: de cima, de baixo
  12 m$^2$             `^` sobe; `_` desce ($CO_2$, $x_i$)
  $\sqrt{2}$           raiz, com o teto crescendo sozinho

O `^` e o `_` pegam **um** caractere só: `$x^10$` sai como x¹0. Mais de um
caractere, põe chave: `$x^{10}$`.

Repare no `m$^2$`: a unidade fica no texto e só o expoente entra na fórmula.
Dá para escrever `$12\ \mathrm{m}^2$` também, mas aí a unidade inteira entra no
modo matemático e você precisa dizer que ela é reta.

MISSÃO: a nota da horta tem fração, área e raiz digitadas com as teclas.
Deixe como no `objetivo.pdf` — e sem mexer nos números.

> dica: são três consertos: a parte que cada um rega, a área do canteiro e a medida da cerca
> dica: a fração tem um comando com dois argumentos; a área precisa do número que sobe; veja `ficha frac`, `ficha indices` e `ficha sqrt`
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \begin{document}
> solucao: O canteiro da horta tem 12 m$^2$ e cada morador rega $\frac{1}{3}$ dele por dia.
> solucao: A cerca do lado comprido mede $\sqrt{2} \times 3$ m, ou seja 4,24 m.
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
O canteiro da horta tem 12 m2 e cada morador rega 1/3 dele por dia.
A cerca do lado comprido mede raiz de 2 vezes 3 m, ou seja 4,24 m.
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
O canteiro da horta tem 12 m$^2$ e cada morador rega $\frac{1}{3}$ dele por dia.
A cerca do lado comprido mede $\sqrt{2} \times 3$ m, ou seja 4,24 m.
\end{document}
X
```

```check
compila
usou_tex '\\frac\{1\}\{3\}' "a parte de cada um é uma fração de verdade"
usou_tex '\\sqrt\{2\}' "a raiz é um comando, não a palavra \"raiz\""
usou_tex '\^\{?2\}?' "a área precisa do 2 em cima (expoente), não do 2 ao lado"
fora_do_pdf "1/3" "a fração digitada com barra ainda está no PDF"
fora_do_pdf "raiz de 2" "a raiz ainda está escrita por extenso"
no_pdf "ou seja 4,24 m."
```

## x3-c · A fórmula numerada
> etapa: 3
> tipo: fazer
> requer: latexmk, pdftotext
> fichas: amsmath, equation

Fórmula que o texto cita precisa de número — e número se escreve à mão uma vez
só: na segunda fórmula inserida no meio, todas as citações do texto ficam
erradas. É o mesmo problema da seção numerada à mão, com a mesma saída:

  \begin{equation}\label{eq:rateio}
  c = \frac{g}{m}
  \end{equation}

  como mostra a \eqref{eq:rateio}     → como mostra a (1)

O `\label` dá um nome à fórmula, o LaTeX conta os números e o `\eqref` escreve
o número com os parênteses no lugar da citação. O número viaja pelo `.aux`, e
por isso só aparece certo na segunda compilação — o `compilar` da arena (que é
o `latexmk`) roda quantas vezes precisar.

O `\eqref` vem do `amsmath`, o pacote de matemática que todo preâmbulo com
conta carrega.

MISSÃO: no relatório da caixinha, a fórmula está destacada mas sem número, e o
texto diz "a fórmula acima". Numere a fórmula e cite por referência, como no
`objetivo.pdf`.

> dica: a fórmula destacada tem um ambiente que numera sozinho; e a citação não pode conter o número escrito
> dica: pra citar, a fórmula precisa de um nome; o comando que escreve o número com parênteses vem do amsmath (veja `ficha equation`)
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \usepackage{amsmath}
> solucao: \begin{document}
> solucao: A conta da caixinha é o gasto do mês dividido pelos moradores:
> solucao: \begin{equation}\label{eq:rateio}
> solucao: c = \frac{g}{m}
> solucao: \end{equation}
> solucao: Com o gás de dezembro, a \eqref{eq:rateio} deu 30 reais por morador.
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
A conta da caixinha é o gasto do mês dividido pelos moradores:
\[ c = \frac{g}{m} \]
Com o gás de dezembro, a fórmula acima deu 30 reais por morador.
\end{document}
X
alvo <<'X'
\documentclass{article}
\usepackage{amsmath}
\begin{document}
A conta da caixinha é o gasto do mês dividido pelos moradores:
\begin{equation}\label{eq:rateio}
c = \frac{g}{m}
\end{equation}
Com o gás de dezembro, a \eqref{eq:rateio} deu 30 reais por morador.
\end{document}
X
```

```check
compila
carregou amsmath.sty "o \\eqref vem do amsmath: falta carregar o pacote"
usou_tex '\\begin\{equation\}' "a fórmula destacada que numera sozinha é um ambiente"
usou_tex '\\label\{' "sem nome, não há como citar a fórmula"
usou_tex '\\eqref\{' "o número da citação tem que vir do LaTeX, não da sua mão"
nao_usou_tex 'fórmula acima' "a citação agora é o número da equação"
no_pdf "a (1) deu 30 reais por morador" "a citação tem que sair como (1), o número da fórmula"
sem_aviso "undefined references" "tem \\eqref apontando pra um \\label que não existe"
```

## x3-d · Alinhar no igual
> etapa: 3
> tipo: fazer
> requer: latexmk, pdftotext
> fichas: align, sum

Conta de vários passos não são várias fórmulas soltas: é um bloco, alinhado no
sinal de igual. O `align` do amsmath faz isso com a mesma dupla da tabela — `&`
marca onde alinhar, `\\` troca de linha:

  \begin{align*}
  \bar{x} &= \frac{1}{4}\sum_{i=1}^{4} x_i \\
          &= \frac{48}{4} = 12
  \end{align*}

O `\sum` é um operador grande: em display ele cresce e põe os limites em cima e
embaixo (`_` embaixo, `^` em cima); inline os limites ficam do lado, pra caber
na altura da linha.

`align` numera cada linha; `align*` não numera nenhuma. Pra uma conta de várias
linhas que é **uma** equação só, o jeito é `equation` com `aligned` dentro.

MISSÃO: no caderno do consumo, os três passos da média estão em três fórmulas
destacadas soltas. Junte num bloco alinhado no `=`, sem numeração, e escreva o
primeiro passo com o somatório — como no `objetivo.pdf`.

> dica: no bloco, o que repete (o lado esquerdo) aparece só na primeira linha; o resto se alinha nele
> dica: o `&` diz onde alinhar e o `\\` acaba a linha; a versão que não numera tem asterisco (veja `ficha align`)
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \usepackage{amsmath}
> solucao: \begin{document}
> solucao: A média do consumo de água dos quatro meses:
> solucao: \begin{align*}
> solucao: \bar{x} &= \frac{1}{4}\sum_{i=1}^{4} x_i \\
> solucao:         &= \frac{12 + 15 + 9 + 12}{4} \\
> solucao:         &= 12
> solucao: \end{align*}
> solucao: Doze mil litros por mês é o limite da caixa de água.
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
A média do consumo de água dos quatro meses:
\[ \bar{x} = (12 + 15 + 9 + 12) / 4 \]
\[ \bar{x} = 48 / 4 \]
\[ \bar{x} = 12 \]
Doze mil litros por mês é o limite da caixa de água.
\end{document}
X
alvo <<'X'
\documentclass{article}
\usepackage{amsmath}
\begin{document}
A média do consumo de água dos quatro meses:
\begin{align*}
\bar{x} &= \frac{1}{4}\sum_{i=1}^{4} x_i \\
        &= \frac{12 + 15 + 9 + 12}{4} \\
        &= 12
\end{align*}
Doze mil litros por mês é o limite da caixa de água.
\end{document}
X
```

```check
compila
carregou amsmath.sty "o align vem do amsmath: falta carregar o pacote"
usou_tex '\\begin\{align\*\}' "o bloco alinhado que não numera é o align*"
nao_usou_tex '\\\[' "as três fórmulas soltas saem: agora é um bloco só"
[ "$(_tex | grep -o '&' | wc -l)" -ge 3 ] || falha "cada linha do bloco precisa do & dizendo onde alinhar"
usou_tex '\\sum' "o primeiro passo é a soma dos quatro meses: use o somatório"
usou_tex '_\{?i ?= ?1\}?' "o somatório precisa dos limites (de i=1 até 4)"
fora_do_pdf "(1)" "o align* não numera: o bloco sai sem número"
no_pdf "Doze mil litros por mês é o limite da caixa de água."
```

## x3-erro · 300 · A área que não compila
> etapa: 3
> tipo: arrumar
> requer: latexmk, pdftotext

O aviso do mural não compila. O `compilar` mostra a linha e o erro; o expoente
da área tem que continuar no PDF, e o resto do texto fica como está.

> tags: math
> dica: o erro aponta um caractere que só existe num lugar do LaTeX; fora de lá, ele não significa nada
> dica: veja `ficha indices`: o que sobe só sobe dentro da fórmula, e a unidade fica fora dela
> solucao: sed -i 's|m\^2|m$^2$|' main.tex

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
O mural da entrada tem 2 m^2 de área útil, e cada cartaz ocupa 1/8 dela.
Quem quiser espaço avisa no grupo até quarta.
\end{document}
X
```

```check
compila
usou_tex '\$\^' "o expoente tem que continuar lá, agora em modo matemático"
no_pdf "de área útil, e cada cartaz ocupa 1/8 dela."
no_pdf "Quem quiser espaço avisa no grupo até quarta."
```

## x3-unidade · 400 · Quilo em itálico
> etapa: 3
> tipo: arrumar
> requer: latexmk, pdftotext, pdftohtml

A lista da compra compila, mas no PDF as unidades saíram inclinadas e coladas
no número. Elas entraram no lugar errado: lá dentro, letra é variável. Deixe
como no `objetivo.pdf`, sem mudar número nem unidade.

> tags: math
> dica: compare o "kg" do seu PDF com o do objetivo: a diferença é de onde ele está, não de qual comando falta
> dica: veja `ficha textmath`: o que o modo matemático faz com uma palavra, e onde a unidade devia ficar
> solucao: sed -i 's|\$5 kg\$|$5$ kg|; s|\$12 L\$|$12$ L|' main.tex

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
A compra do mês rendeu 5 sacos de arroz de $5 kg$ cada e $12 L$ de leite.
O rateio sai no sábado, na caixinha da cozinha.
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
A compra do mês rendeu 5 sacos de arroz de $5$ kg cada e $12$ L de leite.
O rateio sai no sábado, na caixinha da cozinha.
\end{document}
X
```

```check
compila
fonte "kg" reto "o kg continua dentro da fórmula: é por isso que ele sai inclinado"
no_pdf "de 5 kg cada e 12 L de leite" "número e unidade têm que sair separados, como no objetivo"
no_pdf "O rateio sai no sábado, na caixinha da cozinha."
```

## x3-barra · 450 · Barra não é fração
> etapa: 3
> tipo: arrumar
> requer: latexmk, pdftotext

A média das duas contas de luz está numa fórmula destacada, mas montada com
barra e parêntese, como se fosse calculadora. Faça a fração de verdade, como no
`objetivo.pdf`: com a fração, o parêntese não precisa mais existir.

> tags: math
> dica: o que o parêntese está segurando é o de cima da fração
> dica: veja `ficha frac`: um comando, dois argumentos — o de cima e o de baixo
> solucao: sed -i 's|(112 + 98) / 2|\\frac{112 + 98}{2}|' main.tex

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
A média das duas contas de luz do bimestre ficou assim:
\[ (112 + 98) / 2 = 105 \]
O valor entra no rateio de dezembro.
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
A média das duas contas de luz do bimestre ficou assim:
\[ \frac{112 + 98}{2} = 105 \]
O valor entra no rateio de dezembro.
\end{document}
X
```

```check
compila
usou_tex '\\frac\{' "a fração tem um comando próprio"
nao_usou_tex '/ ?2' "a barra digitada ainda está lá"
nao_usou_tex '\(112' "com a fração, o parêntese não precisa mais existir"
no_pdf "O valor entra no rateio de dezembro."
```

## x3-expoente · 500 · O que sobe e o que desce
> etapa: 3
> tipo: arrumar
> requer: latexmk, pdftotext

A ficha da estufa compila, mas tudo que era pra subir ou descer está na linha:
a área, o índice do gás e a potência do erro da balança. Deixe como no
`objetivo.pdf`. Repare no expoente negativo: ele tem dois caracteres.

> tags: math
> dica: três consertos e um detalhe: um número sobe, um desce, e o terceiro sobe junto com o sinal
> dica: veja `ficha indices`: `^` e `_` pegam um caractere só; mais de um pede chave
> solucao: sed -i 's|24 m2|24 m$^2$|; s|CO2|CO$_2$|; s|1 x 10-3|$1 \\times 10^{-3}$|' main.tex

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
A estufa da faculdade tem 24 m2 cobertos, o sensor de CO2 fica no meio dela
e a balança da bancada tem erro de 1 x 10-3 g.
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
A estufa da faculdade tem 24 m$^2$ cobertos, o sensor de CO$_2$ fica no meio dela
e a balança da bancada tem erro de $1 \times 10^{-3}$ g.
\end{document}
X
```

```check
compila
usou_tex '\^\{?2\}?' "a área tem o 2 em cima"
usou_tex '_\{?2\}?' "no CO2 o 2 desce"
usou_tex '\^\{-3\}' "o expoente -3 tem dois caracteres: sem chave, só o sinal sobe"
usou_tex '\\times' "o x entre 1 e 10 é sinal de vezes, não a letra x"
no_pdf "fica no meio dela e a balança da bancada tem erro de"
```

## x3-display · 550 · Tira a fórmula do parágrafo
> etapa: 3
> tipo: fazer
> requer: latexmk, pdftotext

No relatório da oficina, a fórmula do consumo por pessoa está presa no meio da
frase, com barra no lugar da fração. O revisor pediu ela destacada, numa linha
sozinha, com fração de verdade — e **sem `$$`**, que é TeX velho: no LaTeX a
fórmula destacada abre e fecha de outro jeito. A frase do "onde" continua igual,
com as letras em modo matemático.

> tags: math
> dica: a frase se corta em duas: o que vem antes da fórmula e o "onde" que explica as letras
> dica: veja `ficha math`: o par que destaca a fórmula é o do LaTeX, não o do TeX antigo
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \begin{document}
> solucao: No relatório da oficina, o consumo por pessoa entra como
> solucao: \[ c = \frac{g}{p} \]
> solucao: onde $g$ é o gasto do mês e $p$ é o número de moradores.
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
No relatório da oficina, o consumo por pessoa entra como $c = g / p$, onde $g$
é o gasto do mês e $p$ é o número de moradores.
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
No relatório da oficina, o consumo por pessoa entra como
\[ c = \frac{g}{p} \]
onde $g$ é o gasto do mês e $p$ é o número de moradores.
\end{document}
X
```

```check
compila
usou_tex '\\\[' "a fórmula destacada abre e fecha diferente da que fica no meio da frase"
nao_usou_tex '\$\$' "o \$\$ é TeX velho: no LaTeX a destacada é \\[ … \\]"
usou_tex '\\frac\{g\}\{p\}' "a divisão virou fração de verdade"
nao_usou_tex 'c ?= ?g ?/ ?p' "a fórmula ainda está presa no meio da frase"
no_pdf "onde g é o gasto do mês e p é o número de moradores."
```

## x3-dolar2 · 650 · Hábito de TeX velho
> etapa: 3
> tipo: arrumar
> requer: latexmk, pdftotext

O texto da monitoria veio de um arquivo antigo e as duas fórmulas destacadas
estão entre `$$`. Isso é TeX puro: compila calado (nem o amsmath reclama), mas
o espaço acima e abaixo da fórmula deixa de obedecer a classe do documento.
Troque pelo jeito do LaTeX, sem mudar as fórmulas nem o texto.

> tags: math
> dica: não é o conteúdo da fórmula que muda, é só o que abre e o que fecha cada uma
> dica: veja o `cuidado` da `ficha math`: o par do LaTeX tem duas marcas diferentes, uma pra abrir e outra pra fechar
> solucao: perl -0pi -e 's/\$\$(.*?)\$\$/\\[$1\\]/gs' main.tex

```setup
arq main.tex <<'X'
\documentclass{article}
\usepackage{amsmath}
\begin{document}
Na monitoria, a conversão de unidade saiu assim:
$$ 1 \text{ ha} = 10^4 \text{ m}^2 $$
E a regra de três do adubo:
$$ \frac{x}{250} = \frac{3}{10} $$
Quem faltou pega a lista na segunda.
\end{document}
X
alvo <<'X'
\documentclass{article}
\usepackage{amsmath}
\begin{document}
Na monitoria, a conversão de unidade saiu assim:
\[ 1 \text{ ha} = 10^4 \text{ m}^2 \]
E a regra de três do adubo:
\[ \frac{x}{250} = \frac{3}{10} \]
Quem faltou pega a lista na segunda.
\end{document}
X
```

```check
compila
nao_usou_tex '\$\$' "ainda tem \$\$ no arquivo"
[ "$(_tex | grep -o '\\\[' | wc -l)" = 2 ] || falha "as duas fórmulas destacadas abrem com \\["
[ "$(_tex | grep -o '\\\]' | wc -l)" = 2 ] || falha "cada fórmula destacada fecha com \\]"
usou_tex '\\frac\{x\}\{250\}' "as fórmulas não mudam: só o que abre e fecha"
no_pdf "Quem faltou pega a lista na segunda."
```

## x3-numero · 700 · A equação 2 virou a 3
> etapa: 3
> tipo: arrumar
> requer: latexmk, pdftotext

Entrou uma fórmula nova no meio do relatório e os números escritos à mão no
texto passaram a apontar pra fórmula errada: onde está "equação 1" era pra ser
a segunda, e onde está "equação 2" era pra ser a terceira. Conserte de um jeito
que não aconteça de novo — o número no PDF tem que vir com parênteses, como o
LaTeX escreve.

> tags: math, referencia
> dica: o texto não pode saber o número: ele tem que pedir o número de uma fórmula com nome
> dica: veja `ficha equation`: um comando dá o nome, outro escreve o número com os parênteses
> solucao: grep -n 'equação\|begin{equation}' main.tex
> solucao: perl -0pi -e 's/\\begin\{equation\}\ns = /\\begin{equation}\\label{eq:sacas}\ns = /; s/\\begin\{equation\}\nr = /\\begin{equation}\\label{eq:renda}\nr = /' main.tex
> solucao: sed -i 's|equação 1|\\eqref{eq:sacas}|; s|equação 2|\\eqref{eq:renda}|' main.tex

```setup
arq main.tex <<'X'
\documentclass{article}
\usepackage{amsmath}
\begin{document}
A produtividade do lote entra como
\begin{equation}
p = \frac{c}{a}
\end{equation}
Depois da revisão entrou a conversão em sacas:
\begin{equation}
s = \frac{c}{60}
\end{equation}
E o que sobra depois do desconto:
\begin{equation}
r = p \times 0,9
\end{equation}
A equação 1 é a que o resumo usa, e a equação 2 entra na discussão.
\end{document}
X
```

```check
compila
usou_tex '\\label\{' "sem nome, não há como citar a fórmula"
usou_tex '\\eqref\{' "o número da citação tem que vir do LaTeX"
nao_usou_tex 'equação [0-9]' "o número escrito à mão é o problema: ele não se corrige, se tira"
no_pdf "A (2) é a que o resumo usa, e a (3) entra na discussão."
sem_aviso "undefined references" "tem citação apontando pra um nome que não existe"
```

## x3-align · 750 · Alinhado com espaço
> etapa: 3
> tipo: arrumar
> requer: latexmk, pdftotext

Os três passos da variância estão em três fórmulas destacadas soltas, com
`\quad` empurrando o `=` pra tentar alinhar — e sem número nenhum. É **uma**
equação de três linhas: junte num bloco alinhado no `=`, com um número só, que
o texto já cita como (1).

> tags: math
> dica: o alinhamento não se faz com espaço: existe um ambiente que alinha por coluna, como a tabela faz
> dica: um número pro bloco todo = o ambiente que numera por fora, e o que alinha por dentro; veja `ficha align`
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \usepackage{amsmath}
> solucao: \begin{document}
> solucao: A variância das quatro contas de água:
> solucao: \begin{equation}
> solucao: \begin{aligned}
> solucao: s^2 &= \frac{\sum (x_i - \bar{x})^2}{n - 1} \\
> solucao:     &= \frac{37,5}{3} \\
> solucao:     &= 12,5
> solucao: \end{aligned}
> solucao: \end{equation}
> solucao: O resultado (1) entra na tabela do relatório.
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\usepackage{amsmath}
\begin{document}
A variância das quatro contas de água:
\[ s^2 = \frac{\sum (x_i - \bar{x})^2}{n - 1} \]
\[ \quad\quad = \frac{37,5}{3} \]
\[ \quad\quad = 12,5 \]
O resultado (1) entra na tabela do relatório.
\end{document}
X
```

```check
compila
carregou amsmath.sty "o bloco alinhado vem do amsmath"
usou_tex '\\begin\{equation\}' "o bloco todo é uma equação só: é ela que leva o número"
usou_tex '\\begin\{aligned\}' "quem alinha por dentro, sem numerar cada linha, é o aligned"
nao_usou_tex '\\quad' "alinhamento não se faz empurrando com espaço"
[ "$(_tex | grep -o '&' | wc -l)" -ge 3 ] || falha "cada linha do bloco se alinha no = com o &"
nao_usou_tex '\\\[' "as três fórmulas soltas saem: agora é um bloco só"
no_pdf "O resultado (1) entra na tabela do relatório."
[ "$(_pdftxt | grep -o '(1)' | wc -l)" = 2 ] || falha "a conta tem que sair com um número só, o (1) — e o texto já cita (1)"
```

## x3-soma · 850 · A média por extenso
> etapa: 3
> tipo: fazer
> requer: latexmk, pdftotext

No plano de ensino, a média final está escrita por extenso: "a soma das notas
das quatro provas dividida por quatro". Troque pela fórmula de verdade,
destacada e numerada, com somatório de $i = 1$ até 4 — e faça o texto citar o
número dela em vez de repetir a conta. A frase por extenso sai.

> tags: math
> dica: o somatório é um operador com dois limites: um embaixo, onde a conta começa, e um em cima, onde ela acaba
> dica: a fórmula precisa de nome pra ser citada; veja `ficha sum` e `ficha equation`
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \usepackage{amsmath}
> solucao: \begin{document}
> solucao: A média final da disciplina é
> solucao: \begin{equation}\label{eq:media}
> solucao: \bar{n} = \frac{1}{4}\sum_{i=1}^{4} n_i
> solucao: \end{equation}
> solucao: Com 7, 8, 6 e 9 nas provas, a \eqref{eq:media} deu 7,5 de média.
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\usepackage{amsmath}
\begin{document}
A média final da disciplina é a soma das notas das quatro provas dividida
por quatro.
Com 7, 8, 6 e 9 nas provas, a soma das notas dividida por quatro deu 7,5 de média.
\end{document}
X
alvo <<'X'
\documentclass{article}
\usepackage{amsmath}
\begin{document}
A média final da disciplina é
\begin{equation}\label{eq:media}
\bar{n} = \frac{1}{4}\sum_{i=1}^{4} n_i
\end{equation}
Com 7, 8, 6 e 9 nas provas, a \eqref{eq:media} deu 7,5 de média.
\end{document}
X
```

```check
compila
usou_tex '\\sum' "a soma dos quatro é um somatório"
usou_tex '_\{?i ?= ?1\}?' "falta o limite de baixo: onde a soma começa"
usou_tex '\^\{?4\}?' "falta o limite de cima: onde a soma acaba"
usou_tex '\\begin\{equation\}' "a fórmula tem que ser destacada e numerada"
usou_tex '\\eqref\{' "o texto cita o número da fórmula, não a conta por extenso"
fora_do_pdf "soma das notas das quatro provas dividida" "a frase por extenso sai: quem diz isso agora é a fórmula"
no_pdf "a (1) deu 7,5 de média"
```

## x4-a · A tabela crua
> etapa: 4
> tipo: fazer
> requer: latexmk, pdftotext
> fichas: tabular, hline

Tabela no LaTeX não se desenha nem se alinha com espaço: se declara. A primeira
coisa é o **preâmbulo de colunas** — uma letra por coluna, dizendo o
alinhamento. Depois cada célula vai separada por `&`, e cada linha termina em
`\\`.

  \begin{tabular}{lrr}        l esquerda, c centro, r direita
  Mês & Consumo & Valor \\
  Janeiro & 12 & 112,50 \\
  Fevereiro & 15 & 98,00 \\
  \end{tabular}

Texto em `l`, número em `r`: assim a casa decimal de um valor fica embaixo da do
outro. Espaço digitado dentro da célula não conta pro desenho — quem mede a
largura de cada coluna é o LaTeX, pela célula mais larga.

MISSÃO: as contas de água estão alinhadas com espaço, como num bloco de notas.
Faça uma tabela de verdade, como no `objetivo.pdf`: rótulo à esquerda, os dois
números à direita, a linha do cabeçalho em cima.

> dica: antes das células, a tabela precisa saber quantas colunas são e pra que lado cada uma alinha
> dica: o separador de célula e o fim de linha são os mesmos dois sinais do align; veja `ficha tabular`
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \begin{document}
> solucao: Contas de água do bimestre:
> solucao:
> solucao: \begin{tabular}{lrr}
> solucao: Mês & Consumo & Valor \\
> solucao: Janeiro & 12 & 112,50 \\
> solucao: Fevereiro & 15 & 98,00 \\
> solucao: \end{tabular}
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
Contas de água do bimestre:

Mês       Consumo   Valor
Janeiro   12        112,50
Fevereiro 15        98,00
\end{document}
X
alvo <<'X'
\documentclass{article}
\begin{document}
Contas de água do bimestre:

\begin{tabular}{lrr}
Mês & Consumo & Valor \\
Janeiro & 12 & 112,50 \\
Fevereiro & 15 & 98,00 \\
\end{tabular}
\end{document}
X
```

```check
compila
usou_tex '\\begin\{tabular\}\{ *l *r *r *\}' "o preâmbulo diz três colunas: texto à esquerda, os dois números à direita"
[ "$(_tex | grep -o '&' | wc -l)" -ge 6 ] || falha "cada célula se separa da outra com &: são três colunas em três linhas"
no_pdf "112,50"
no_pdf "Fevereiro"
no_pdf "Contas de água do bimestre:"
```

## x4-b · Linhas que ajudam
> etapa: 4
> tipo: fazer
> requer: latexmk, pdftotext
> fichas: booktabs

A tabela que todo mundo escreve na primeira vez tem grade inteira: `|` entre as
colunas e `\hline` entre as linhas. É o desenho da planilha na tela, e na página
ele fica sujo — as linhas se encostam no texto e a vertical corta o branco que
já separava as colunas.

A tipografia de tabela científica pede o contrário: **nenhuma** linha vertical e
três horizontais, com ar em volta. É o que o `booktabs` faz:

  \usepackage{booktabs}
  \begin{tabular}{lrr}
  \toprule                    em cima de tudo
  Mês & Consumo & Valor \\
  \midrule                    só debaixo do cabeçalho
  Janeiro & 12 & 112,50 \\
  \bottomrule                 fechando
  \end{tabular}

São quatro comandos (`\cmidrule` é o quarto) e uma opinião. Os três substituem o
`\hline`: misturar os dois faz o espaçamento brigar.

MISSÃO: a tabela do rateio está com grade de planilha. Deixe como no
`objetivo.pdf`: as três linhas do booktabs, nenhuma vertical.

> dica: o preâmbulo também desenha linha — olhe o que está entre as letras das colunas
> dica: três linhas, três comandos, e o pacote tem que ser carregado; veja `ficha booktabs`
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \usepackage{booktabs}
> solucao: \begin{document}
> solucao: Rateio de dezembro:
> solucao:
> solucao: \begin{tabular}{lr}
> solucao: \toprule
> solucao: Morador & Valor \\
> solucao: \midrule
> solucao: Quarto 1 & 112,50 \\
> solucao: Quarto 2 & 98,00 \\
> solucao: Quarto 3 & 98,00 \\
> solucao: \bottomrule
> solucao: \end{tabular}
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
Rateio de dezembro:

\begin{tabular}{|l|r|}
\hline
Morador & Valor \\ \hline
Quarto 1 & 112,50 \\ \hline
Quarto 2 & 98,00 \\ \hline
Quarto 3 & 98,00 \\ \hline
\end{tabular}
\end{document}
X
alvo <<'X'
\documentclass{article}
\usepackage{booktabs}
\begin{document}
Rateio de dezembro:

\begin{tabular}{lr}
\toprule
Morador & Valor \\
\midrule
Quarto 1 & 112,50 \\
Quarto 2 & 98,00 \\
Quarto 3 & 98,00 \\
\bottomrule
\end{tabular}
\end{document}
X
```

```check
compila
carregou booktabs.sty "as três linhas vêm do booktabs: falta carregar o pacote"
usou_tex '\\toprule' "falta a linha de cima"
usou_tex '\\midrule' "falta a linha debaixo do cabeçalho"
usou_tex '\\bottomrule' "falta a linha que fecha a tabela"
nao_usou_tex '\\hline' "o \\hline não convive com as linhas do booktabs: ele sai"
nao_usou_tex '\\begin\{tabular\}\{[^}]*\|' "ainda tem linha vertical no preâmbulo"
no_pdf "Quarto 3"
no_pdf "112,50"
```

## x4-c · Número com régua
> etapa: 4
> tipo: fazer
> requer: latexmk, pdftotext, tex:siunitx
> fichas: siunitx, scolumn

Coluna `r` alinha pela direita, e aí 112,50 e 98,0 ficam com a vírgula em
lugares diferentes. Número de verdade se alinha pela **vírgula** — e isso a
coluna `S` do `siunitx` faz sozinha:

  \usepackage{siunitx}
  \sisetup{output-decimal-marker={,}}      vírgula decimal no documento todo

  \begin{tabular}{l S[table-format=3.2]}
  \toprule
  Mês & {Valor (R\$)} \\        cabeçalho entre chaves: senão o S tenta ler número
  \midrule
  Janeiro & 112.50 \\           você digita com ponto…
  Fevereiro & 98.00 \\          …e sai com vírgula, no formato pedido
  \bottomrule
  \end{tabular}

`table-format=3.2` reserva três dígitos antes e dois depois da vírgula, pra
largura da coluna não dançar. E a unidade vai **uma vez**, no cabeçalho — não
repetida em cada célula.

MISSÃO: na tabela do consumo, cada célula carrega o "R$" e os valores estão
desalinhados. Deixe como no `objetivo.pdf`: unidade no cabeçalho, coluna de
número alinhada pela vírgula, valores digitados com ponto.

> dica: duas mudanças: a unidade sai das células e sobe pro cabeçalho; e a coluna de número deixa de ser alinhada pela direita
> dica: o tipo de coluna que entende número vem do siunitx, e a vírgula se escolhe uma vez no preâmbulo; veja `ficha scolumn`
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \usepackage{booktabs}
> solucao: \usepackage{siunitx}
> solucao: \sisetup{output-decimal-marker={,}}
> solucao: \begin{document}
> solucao: Consumo de água por mês:
> solucao:
> solucao: \begin{tabular}{l S[table-format=4.2]}
> solucao: \toprule
> solucao: Mês & {Valor (R\$)} \\
> solucao: \midrule
> solucao: Janeiro & 112.50 \\
> solucao: Fevereiro & 98.00 \\
> solucao: Março & 1250.00 \\
> solucao: \bottomrule
> solucao: \end{tabular}
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\usepackage{booktabs}
\begin{document}
Consumo de água por mês:

\begin{tabular}{lr}
\toprule
Mês & Valor \\
\midrule
Janeiro & R\$ 112,50 \\
Fevereiro & R\$ 98,00 \\
Março & R\$ 1250,00 \\
\bottomrule
\end{tabular}
\end{document}
X
alvo <<'X'
\documentclass{article}
\usepackage{booktabs}
\usepackage{siunitx}
\sisetup{output-decimal-marker={,}}
\begin{document}
Consumo de água por mês:

\begin{tabular}{l S[table-format=4.2]}
\toprule
Mês & {Valor (R\$)} \\
\midrule
Janeiro & 112.50 \\
Fevereiro & 98.00 \\
Março & 1250.00 \\
\bottomrule
\end{tabular}
\end{document}
X
```

```check
compila
carregou siunitx.sty "a coluna que entende número vem do siunitx"
usou_tex '\{ *l *S' "a coluna dos valores tem que ser do tipo que entende número"
usou_tex 'output-decimal-marker' "o ponto que você digita só sai como vírgula se o documento pedir"
nao_usou_tex 'R..\$ *[0-9]' "o R\$ sai das células: a unidade vai uma vez, no cabeçalho"
no_pdf "Valor (R\$)" "a unidade tem que aparecer no cabeçalho"
no_pdf "112,50" "o valor tem que sair com vírgula decimal"
no_pdf "1250,00"
```

## x4-d · Cabeçalho de grupo e coluna que quebra
> etapa: 4
> tipo: fazer
> requer: latexmk, pdftotext
> fichas: multicolumn, pcolumn

Duas colunas que são duas medidas da mesma coisa pedem cabeçalho de dois
andares: o nome do grupo em cima, abrangendo as duas, e cada medida embaixo.

  & \multicolumn{2}{c}{Chuva} \\     quantas colunas, alinhamento, conteúdo
  \cmidrule(lr){2-3}                 a linha curta, só debaixo do grupo
  Mês & mm & dias \\

E coluna de texto comprido não cabe em `l`: `l`, `c` e `r` não quebram linha, a
célula cresce e a tabela estoura a margem (é o `Overfull \hbox` do log). Coluna
de texto é `p` com uma largura:

  \begin{tabular}{lp{6cm}}      a 2ª coluna tem 6 cm e quebra dentro deles

MISSÃO: na tabela do caderno de campo, "Chuva mm" e "Chuva dias" repetem o
grupo, e a observação passa da margem. Deixe como no `objetivo.pdf`: um
cabeçalho de grupo com a linha curta embaixo, a observação quebrando dentro da
coluna, e nenhum `Overfull` no log.

> dica: o grupo é uma célula só que vale por duas colunas; e a coluna da observação precisa saber a largura dela
> dica: veja `ficha multicolumn` e `ficha pcolumn`: um comando engole colunas, e um tipo de coluna recebe medida
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \usepackage{booktabs}
> solucao: \begin{document}
> solucao: Caderno de campo, primeiro trimestre:
> solucao:
> solucao: \begin{tabular}{lrrp{5cm}}
> solucao: \toprule
> solucao: & \multicolumn{2}{c}{Chuva} & \\
> solucao: \cmidrule(lr){2-3}
> solucao: Mês & mm & dias & Observação \\
> solucao: \midrule
> solucao: Janeiro & 120 & 11 & semana fechada no meio do mês, sem poder entrar no campo \\
> solucao: Fevereiro & 86 & 7 & duas chuvas fortes e o resto do mês seco \\
> solucao: \bottomrule
> solucao: \end{tabular}
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\usepackage{booktabs}
\begin{document}
Caderno de campo, primeiro trimestre:

\begin{tabular}{lrrl}
\toprule
Mês & Chuva mm & Chuva dias & Observação \\
\midrule
Janeiro & 120 & 11 & semana fechada no meio do mês, sem poder entrar no campo \\
Fevereiro & 86 & 7 & duas chuvas fortes e o resto do mês seco \\
\bottomrule
\end{tabular}
\end{document}
X
alvo <<'X'
\documentclass{article}
\usepackage{booktabs}
\begin{document}
Caderno de campo, primeiro trimestre:

\begin{tabular}{lrrp{5cm}}
\toprule
& \multicolumn{2}{c}{Chuva} & \\
\cmidrule(lr){2-3}
Mês & mm & dias & Observação \\
\midrule
Janeiro & 120 & 11 & semana fechada no meio do mês, sem poder entrar no campo \\
Fevereiro & 86 & 7 & duas chuvas fortes e o resto do mês seco \\
\bottomrule
\end{tabular}
\end{document}
X
```

```check
compila
usou_tex '\\multicolumn\{2\}' "o grupo é uma célula que vale por duas colunas"
usou_tex '\\cmidrule' "falta a linha curta debaixo do grupo"
usou_tex 'p\{[0-9]' "a coluna da observação precisa de largura pra quebrar o texto"
nao_usou_tex 'Chuva mm' "o nome do grupo não se repete em cada coluna"
grep -q 'Overfull' "$LOG" && falha "a tabela ainda passa da margem: veja o Overfull no log"
no_pdf "semana fechada no meio do mês, sem poder entrar no campo"
no_pdf "dias"
```

## x4-erro · 350 · Duas linhas numa
> etapa: 4
> tipo: arrumar
> requer: latexmk, pdftotext

A tabela do consumo não compila: `Extra alignment tab has been changed to \cr`.
O LaTeX está contando mais células numa linha do que o preâmbulo permite, e o
conserto é de um caractere. A tabela continua com três colunas e as duas
leituras.

> tags: tabela
> dica: o erro aparece na linha de baixo, mas a culpa é da de cima: o LaTeX não soube onde ela acabou
> dica: veja `ficha tabular`: a célula se separa com um sinal e a linha se encerra com outro
> solucao: sed -i 's|& 112,50$|\& 112,50 \\\\\\\\|' main.tex

```setup
arq main.tex <<'X'
\documentclass{article}
\usepackage{booktabs}
\begin{document}
Leituras do hidrômetro:

\begin{tabular}{lrr}
\toprule
Mês & Consumo & Valor \\
\midrule
Janeiro & 12 & 112,50
Fevereiro & 15 & 98,00 \\
\bottomrule
\end{tabular}
\end{document}
X
```

```check
compila
no_pdf "Janeiro"
no_pdf "Fevereiro"
no_pdf "112,50"
no_pdf "98,00"
[ "$(_tex | grep -c 'Fevereiro')" = 1 ] || falha "a tabela tem as duas leituras, uma em cada linha"
```

## x4-colunas · 400 · Número à esquerda
> etapa: 4
> tipo: arrumar
> requer: latexmk, pdftotext

A tabela do rateio compila, mas as três colunas estão alinhadas à esquerda: as
casas decimais de um valor não ficam embaixo das do outro, e o olho perde a
comparação. Deixe como no `objetivo.pdf`, mexendo só no preâmbulo: rótulo à
esquerda, os dois números à direita.

> tags: tabela
> dica: o alinhamento de cada coluna é declarado uma vez, antes de qualquer célula
> dica: veja `ficha tabular`: uma letra por coluna, e número pede a letra do lado direito
> solucao: sed -i 's|{tabular}{lll}|{tabular}{lrr}|' main.tex

```setup
arq main.tex <<'X'
\documentclass{article}
\usepackage{booktabs}
\begin{document}
Rateio por quarto:

\begin{tabular}{lll}
\toprule
Quarto & Água & Luz \\
\midrule
Quarto 1 & 112,50 & 84,30 \\
Quarto 2 & 98,00 & 112,00 \\
Quarto 3 & 7,40 & 9,60 \\
\bottomrule
\end{tabular}
\end{document}
X
alvo <<'X'
\documentclass{article}
\usepackage{booktabs}
\begin{document}
Rateio por quarto:

\begin{tabular}{lrr}
\toprule
Quarto & Água & Luz \\
\midrule
Quarto 1 & 112,50 & 84,30 \\
Quarto 2 & 98,00 & 112,00 \\
Quarto 3 & 7,40 & 9,60 \\
\bottomrule
\end{tabular}
\end{document}
X
```

```check
compila
usou_tex '\\begin\{tabular\}\{ *l *r *r *\}' "o preâmbulo tem que pedir os dois números à direita"
no_pdf "112,50"
no_pdf "9,60"
no_pdf "Quarto 3"
```

## x4-hline · 500 · Grade de planilha
> etapa: 4
> tipo: arrumar
> requer: latexmk, pdftotext

A tabela das contas veio desenhada como planilha: linha vertical entre todas as
colunas, horizontal entre todas as linhas, e uma linha curta a mais no meio.
Deixe no desenho de tabela de revista, como no `objetivo.pdf` — e sem o
`\hline`, que não convive com as linhas novas.

> tags: tabela
> dica: são três linhas horizontais no fim das contas, e nenhuma vertical: uma em cima, uma debaixo do cabeçalho, uma fechando
> dica: os comandos vêm de um pacote que precisa ser carregado; veja `ficha booktabs`
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \usepackage{booktabs}
> solucao: \begin{document}
> solucao: Leituras do hidrômetro:
> solucao:
> solucao: \begin{tabular}{lrr}
> solucao: \toprule
> solucao: Mês & Consumo & Valor \\
> solucao: \midrule
> solucao: Janeiro & 12 & 112,50 \\
> solucao: Fevereiro & 15 & 98,00 \\
> solucao: Março & 11 & 104,20 \\
> solucao: \bottomrule
> solucao: \end{tabular}
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\begin{document}
Leituras do hidrômetro:

\begin{tabular}{|l|r|r|}
\hline
Mês & Consumo & Valor \\
\hline
Janeiro & 12 & 112,50 \\ \hline
Fevereiro & 15 & 98,00 \\
\cline{1-2}
Março & 11 & 104,20 \\ \hline
\end{tabular}
\end{document}
X
alvo <<'X'
\documentclass{article}
\usepackage{booktabs}
\begin{document}
Leituras do hidrômetro:

\begin{tabular}{lrr}
\toprule
Mês & Consumo & Valor \\
\midrule
Janeiro & 12 & 112,50 \\
Fevereiro & 15 & 98,00 \\
Março & 11 & 104,20 \\
\bottomrule
\end{tabular}
\end{document}
X
```

```check
compila
carregou booktabs.sty "as linhas novas vêm do booktabs"
usou_tex '\\toprule' "falta a linha de cima"
usou_tex '\\midrule' "falta a linha debaixo do cabeçalho"
usou_tex '\\bottomrule' "falta a linha que fecha"
nao_usou_tex '\\hline' "o \\hline sai: ele não convive com as linhas do booktabs"
nao_usou_tex '\\cline' "a linha curta do meio não separa dado de dado"
nao_usou_tex '\\begin\{tabular\}\{[^}]*\|' "ainda tem linha vertical no preâmbulo"
no_pdf "104,20"
no_pdf "Março"
```

## x4-decimal · 600 · A vírgula dançando
> etapa: 4
> tipo: arrumar
> requer: latexmk, pdftotext, tex:siunitx

Na tabela do semestre os valores têm número de casas diferente, e a coluna `r`
alinha pela direita: a vírgula de um fica embaixo do zero do outro. Faça a
coluna entender número e alinhar pela vírgula, como no `objetivo.pdf` — os
valores passam a ser digitados com ponto, e quem escreve a vírgula é o
documento.

> tags: tabela, numero
> dica: a coluna de número vira um tipo de coluna que lê o valor em vez de só empurrar pra direita
> dica: o tipo de coluna vem de um pacote, e a vírgula decimal se decide uma vez no preâmbulo; veja `ficha scolumn`
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \usepackage{booktabs}
> solucao: \usepackage{siunitx}
> solucao: \sisetup{output-decimal-marker={,}}
> solucao: \begin{document}
> solucao: Gasto da casa por mês:
> solucao:
> solucao: \begin{tabular}{l S[table-format=4.2]}
> solucao: \toprule
> solucao: Mês & {Valor} \\
> solucao: \midrule
> solucao: Janeiro & 1250.00 \\
> solucao: Fevereiro & 98.50 \\
> solucao: Março & 7.40 \\
> solucao: \bottomrule
> solucao: \end{tabular}
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\usepackage{booktabs}
\begin{document}
Gasto da casa por mês:

\begin{tabular}{lr}
\toprule
Mês & Valor \\
\midrule
Janeiro & 1250,00 \\
Fevereiro & 98,5 \\
Março & 7,4 \\
\bottomrule
\end{tabular}
\end{document}
X
alvo <<'X'
\documentclass{article}
\usepackage{booktabs}
\usepackage{siunitx}
\sisetup{output-decimal-marker={,}}
\begin{document}
Gasto da casa por mês:

\begin{tabular}{l S[table-format=4.2]}
\toprule
Mês & {Valor} \\
\midrule
Janeiro & 1250.00 \\
Fevereiro & 98.50 \\
Março & 7.40 \\
\bottomrule
\end{tabular}
\end{document}
X
```

```check
compila
carregou siunitx.sty "a coluna que entende número vem do siunitx"
usou_tex 'S\[' "a coluna dos valores tem que ser do tipo que lê número, com o formato pedido"
usou_tex 'output-decimal-marker' "quem escreve a vírgula é o documento, não a célula"
no_pdf "1250,00"
no_pdf "98,50" "o valor tem que sair com as duas casas: é o formato da coluna"
no_pdf "7,40"
```

## x4-unidade · 650 · Unidade em toda célula
> etapa: 4
> tipo: arrumar
> requer: latexmk, pdftotext, tex:siunitx

A tabela da conta de luz repete "kWh" em cada célula, e por isso a coluna é de
texto alinhado à esquerda. Unidade vai uma vez, no cabeçalho, e a coluna passa a
ser de número — como no `objetivo.pdf`. O cabeçalho da coluna de número vai
entre chaves, senão o tipo novo de coluna tenta ler ele como valor.

> tags: tabela, numero
> dica: o que repete em toda célula não é dado: é o nome da coluna
> dica: tirando a unidade, a célula fica só com número — e aí vale a coluna que alinha pela vírgula (`ficha scolumn`)
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \usepackage{booktabs}
> solucao: \usepackage{siunitx}
> solucao: \sisetup{output-decimal-marker={,}}
> solucao: \begin{document}
> solucao: Consumo de luz do semestre:
> solucao:
> solucao: \begin{tabular}{l S[table-format=3.0]}
> solucao: \toprule
> solucao: Mês & {Consumo (kWh)} \\
> solucao: \midrule
> solucao: Janeiro & 320 \\
> solucao: Fevereiro & 298 \\
> solucao: Março & 341 \\
> solucao: \bottomrule
> solucao: \end{tabular}
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\usepackage{booktabs}
\begin{document}
Consumo de luz do semestre:

\begin{tabular}{ll}
\toprule
Mês & Consumo \\
\midrule
Janeiro & 320 kWh \\
Fevereiro & 298 kWh \\
Março & 341 kWh \\
\bottomrule
\end{tabular}
\end{document}
X
alvo <<'X'
\documentclass{article}
\usepackage{booktabs}
\usepackage{siunitx}
\sisetup{output-decimal-marker={,}}
\begin{document}
Consumo de luz do semestre:

\begin{tabular}{l S[table-format=3.0]}
\toprule
Mês & {Consumo (kWh)} \\
\midrule
Janeiro & 320 \\
Fevereiro & 298 \\
Março & 341 \\
\bottomrule
\end{tabular}
\end{document}
X
```

```check
compila
carregou siunitx.sty "a coluna de número vem do siunitx"
usou_tex 'S\[' "a coluna do consumo tem que ser do tipo que lê número"
[ "$(_tex | grep -o 'kWh' | wc -l)" = 1 ] || falha "a unidade aparece uma vez só, no cabeçalho"
no_pdf "Consumo (kWh)" "a unidade tem que sair no cabeçalho da coluna"
no_pdf "341"
no_pdf "Fevereiro"
```

## x4-larga · 700 · A tabela que passou da margem
> etapa: 4
> tipo: arrumar
> requer: latexmk, pdftotext, tex:tabularx

A tabela de tratamentos tem uma coluna de descrição comprida, e ela não quebra:
a tabela passa da margem (o `Overfull \hbox` aparece no log do `compilar`) e o
texto some na borda da folha. Faça a descrição quebrar dentro da coluna, usando
a largura do texto do documento — **sem** medida em centímetro chumbada, que
morre quando a margem muda.

> tags: tabela
> dica: `l`, `c` e `r` não quebram linha nenhuma: a coluna de texto precisa de outro tipo
> dica: existe um ambiente de tabela que recebe a largura total e uma coluna que ocupa o que sobra; veja `ficha pcolumn`
> dica: ainda sobra um Overfull de 15pt: tabela do tamanho exato do texto também leva o recuo do parágrafo, e some dentro de um ambiente que centraliza (`___{center}`)
> solucao: perl -0pi -e 's/\\usepackage\{booktabs\}/\\usepackage{booktabs}\n\\usepackage{tabularx}/; s/\\begin\{tabular\}\{ll\}/\\begin{center}\n\\begin{tabularx}{\\textwidth}{lX}/; s/\\end\{tabular\}/\\end{tabularx}\n\\end{center}/' main.tex

```setup
arq main.tex <<'X'
\documentclass{article}
\usepackage{booktabs}
\begin{document}
Tratamentos da oficina de compostagem:

\begin{tabular}{ll}
\toprule
Tratamento & Descrição \\
\midrule
T1 & pilha revirada toda semana, com folha seca e resto de cozinha \\
T2 & pilha sem revirar, coberta com lona preta até o fim do mês \\
\bottomrule
\end{tabular}
\end{document}
X
```

```check
compila
carregou tabularx.sty "a coluna que divide a largura que sobra vem do tabularx"
usou_tex '\\begin\{tabularx\}' "o ambiente que recebe a largura total é o tabularx"
usou_tex 'textwidth|linewidth' "a largura é a do texto do documento, não um número de centímetros"
usou_tex '\{ *l *X *\}' "a coluna da descrição é a que ocupa o resto da linha"
grep -q 'Overfull' "$LOG" && falha "a tabela ainda passa da margem: veja o Overfull no log"
no_pdf "pilha revirada toda semana, com folha seca e resto de cozinha"
no_pdf "coberta com lona preta até o fim do mês"
```

## x4-cabecalho · 750 · Grupo repetido no cabeçalho
> etapa: 4
> tipo: arrumar
> requer: latexmk, pdftotext

No caderno de campo, o cabeçalho repete o nome do grupo em cada coluna: "Chuva
(mm)", "Chuva (dias)", "Temp (min)", "Temp (max)". São dois grupos de duas
medidas: ponha cada nome uma vez, abrangendo as duas colunas dele, com a linha
curta embaixo — como no `objetivo.pdf`.

> tags: tabela
> dica: o cabeçalho passa a ter dois andares: em cima o nome do grupo, embaixo a medida de cada coluna
> dica: uma célula que vale por duas colunas tem comando próprio, e a linha curta vem do booktabs; veja `ficha multicolumn`
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \usepackage{booktabs}
> solucao: \begin{document}
> solucao: Caderno de campo, primeiro trimestre:
> solucao:
> solucao: \begin{tabular}{lrrrr}
> solucao: \toprule
> solucao: & \multicolumn{2}{c}{Chuva} & \multicolumn{2}{c}{Temp} \\
> solucao: \cmidrule(lr){2-3} \cmidrule(lr){4-5}
> solucao: Mês & mm & dias & min & max \\
> solucao: \midrule
> solucao: Janeiro & 120 & 11 & 18 & 31 \\
> solucao: Fevereiro & 86 & 7 & 19 & 32 \\
> solucao: Março & 142 & 13 & 17 & 29 \\
> solucao: \bottomrule
> solucao: \end{tabular}
> solucao: \end{document}
> solucao: EOF

```setup
arq main.tex <<'X'
\documentclass{article}
\usepackage{booktabs}
\begin{document}
Caderno de campo, primeiro trimestre:

\begin{tabular}{lrrrr}
\toprule
Mês & Chuva (mm) & Chuva (dias) & Temp (min) & Temp (max) \\
\midrule
Janeiro & 120 & 11 & 18 & 31 \\
Fevereiro & 86 & 7 & 19 & 32 \\
Março & 142 & 13 & 17 & 29 \\
\bottomrule
\end{tabular}
\end{document}
X
alvo <<'X'
\documentclass{article}
\usepackage{booktabs}
\begin{document}
Caderno de campo, primeiro trimestre:

\begin{tabular}{lrrrr}
\toprule
& \multicolumn{2}{c}{Chuva} & \multicolumn{2}{c}{Temp} \\
\cmidrule(lr){2-3} \cmidrule(lr){4-5}
Mês & mm & dias & min & max \\
\midrule
Janeiro & 120 & 11 & 18 & 31 \\
Fevereiro & 86 & 7 & 19 & 32 \\
Março & 142 & 13 & 17 & 29 \\
\bottomrule
\end{tabular}
\end{document}
X
```

```check
compila
[ "$(_tex | grep -o '\\multicolumn' | wc -l)" = 2 ] || falha "são dois grupos: um nome pra cada par de colunas"
[ "$(_tex | grep -o '\\cmidrule' | wc -l)" = 2 ] || falha "cada grupo leva a linha curta embaixo do nome dele"
[ "$(_pdftxt | grep -o 'Chuva' | wc -l)" = 1 ] || falha "o nome do grupo aparece uma vez, não em cada coluna"
[ "$(_pdftxt | grep -o 'Temp' | wc -l)" = 1 ] || falha "o nome do grupo aparece uma vez, não em cada coluna"
no_pdf "dias"
no_pdf "142"
```

## x4-monta · 800 · Da anotação pra tabela
> etapa: 4
> tipo: fazer
> requer: latexmk, pdftotext

O `dados.txt` tem as leituras anotadas no caderno, uma por linha. Monte com elas
a tabela do relatório no `main.tex`, no desenho de tabela de revista (três
linhas horizontais, nenhuma vertical), com o mês à esquerda e os dois números à
direita, e o cabeçalho que já está escrito na primeira linha do arquivo. O
`dados.txt` fica intacto.

> tags: tabela
> dica: olhe o arquivo antes: quantas colunas são, qual é o cabeçalho e quantas linhas de dado existem
> dica: o preâmbulo de colunas vem primeiro, as três linhas horizontais são do booktabs (`ficha booktabs`)
> solucao: cat dados.txt
> solucao: cat > main.tex <<'EOF'
> solucao: \documentclass{article}
> solucao: \usepackage{booktabs}
> solucao: \begin{document}
> solucao: Leituras do semestre:
> solucao:
> solucao: \begin{tabular}{lrr}
> solucao: \toprule
> solucao: Mês & Consumo & Valor \\
> solucao: \midrule
> solucao: Abril & 14 & 108,40 \\
> solucao: Maio & 11 & 96,20 \\
> solucao: Junho & 9 & 88,70 \\
> solucao: \bottomrule
> solucao: \end{tabular}
> solucao: \end{document}
> solucao: EOF

```setup
arq dados.txt <<'X'
Mês Consumo Valor
Abril 14 108,40
Maio 11 96,20
Junho 9 88,70
X
arq main.tex <<'X'
\documentclass{article}
\begin{document}
Leituras do semestre:
\end{document}
X
```

```check
compila
intacto dados.txt
carregou booktabs.sty "o desenho de tabela de revista vem do booktabs"
usou_tex '\\begin\{tabular\}\{ *l *r *r *\}' "três colunas: mês à esquerda, os dois números à direita"
usou_tex '\\toprule' "falta a linha de cima"
usou_tex '\\midrule' "falta a linha debaixo do cabeçalho"
usou_tex '\\bottomrule' "falta a linha que fecha"
nao_usou_tex '\\hline' "no desenho de revista não entra \\hline"
for v in Abril Maio Junho 108,40 96,20 88,70 Consumo; do
  no_pdf "$v" "falta $v na tabela"
done
```

## x4-pagina · 900 · Tabela que não cabe na página
> etapa: 4
> tipo: arrumar
> requer: latexmk, pdftotext

A série de leituras tem 60 linhas e a tabela é uma caixa só: ela passa do fim da
página e o que sobra se perde na borda. Faça a tabela quebrar entre as páginas,
repetindo o cabeçalho em cada uma — e não mude nenhum dado.

> tags: tabela
> dica: `tabular` é uma caixa fechada: o que você precisa é de um ambiente de tabela que saiba virar a página
> dica: nele, você marca até onde vai o cabeçalho que repete; veja `ficha longtable`
> solucao: perl -0pi -e 's/\\usepackage\{booktabs\}/\\usepackage{booktabs}\n\\usepackage{longtable}/; s/\\begin\{tabular\}\{lrr\}/\\begin{longtable}{lrr}/; s/\\end\{tabular\}/\\end{longtable}/; s/(\\midrule\n)/$1\\endhead\n/' main.tex

```setup
{
printf '\\documentclass{article}\n\\usepackage{booktabs}\n\\begin{document}\n\nLeituras do hidrômetro, dia a dia:\n\n\\begin{tabular}{lrr}\n\\toprule\nData & Consumo & Valor \\\\\n\\midrule\n'
i=1
while [ "$i" -le 60 ]; do
  printf '2026-%02d-%02d & %d & %d,40 \\\\\n' $(( (i-1)/30 + 1 )) $(( (i-1)%30 + 1 )) "$((100 + i))" "$((80 + i))"
  i=$((i+1))
done
printf '\\bottomrule\n\\end{tabular}\n\\end{document}\n'
} > main.tex
```

```check
compila
carregou longtable.sty "a tabela que vira a página vem do longtable"
usou_tex '\\begin\{longtable\}' "o ambiente que quebra entre páginas é o longtable"
usou_tex '\\endhead' "falta marcar até onde vai o cabeçalho que repete em cada página"
nao_usou_tex '\\begin\{tabular\}' "a tabela virou longtable: o tabular sai"
[ "$(pdfinfo "$PDF" | awk '/^Pages/{print $2}')" -ge 2 ] || falha "a tabela tem que ocupar mais de uma página"
[ "$(_pdftxt | grep -o 'Consumo' | wc -l)" -ge 2 ] || falha "o cabeçalho tem que se repetir em cada página"
no_pdf "160"
no_pdf "2026-01-01"
```
