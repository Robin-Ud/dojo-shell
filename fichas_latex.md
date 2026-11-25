# Fichas da trilha latex

`## nome · ano`, `> etapa: N`, `> resumo:` (uma linha), o texto. Linhas que
começam com `núcleo`, `pacote` ou `classe` dizem de onde o comando vem (o
"POSIX × GNU" do LaTeX); `exemplo` mostra como aparece num relatório, TCC ou
artigo; `cuidado` diz quando não usar. `> papel: base` é o mecanismo, pra
entender (no trabalho de verdade costuma vir por outro caminho); `> papel: uso`
é o que vai no seu arquivo.

## tex · 1978
> etapa: 1
> resumo: Knuth, 1978: o motor que monta a página. Tudo na trilha roda em cima dele
> papel: base

Em 1977 o Donald Knuth recebeu as provas da 2ª edição do volume 2 do seu livro
(The Art of Computer Programming) e achou a tipografia feia: a editora tinha
trocado a composição em chumbo por fotocomposição. Resolveu escrever o próprio
programa, achando que levaria uns meses. A 1ª versão saiu em 1978 e ele levou
uns dez anos até dar por pronto. O nome vem do grego τέχνη (arte, técnica); o X
é um "chi", e não um xis.

O TeX é um compilador: lê um arquivo de texto com comandos e escreve as páginas.
Quebra linha, hifeniza e põe a fórmula no lugar sozinho. A versão não sobe: vai
chegando perto de π (hoje é 3.141592653). Knuth congelou o programa e paga um
cheque simbólico de US$ 2,56 por bug achado.

  núcleo    tex é o motor; pdflatex, xelatex e lualatex são o mesmo motor ensinado a escrever PDF
  olhe      pdflatex --version · latexmk -v
  exemplo   você nunca chama o tex direto: no TCC é latexmk -pdf tcc.tex (o compilar da arena faz isso)
  cuidado   quase ninguém escreve TeX puro: os comandos de baixo nível (\def, \hbox) existem,
            mas no dia a dia você usa o LaTeX, que embrulha isso tudo

## latex · 1984
> etapa: 1
> resumo: Lamport, anos 80: macros sobre o TeX pra você dizer O QUE é, não COMO fica
> papel: base

O Leslie Lamport (que depois ganhou o prêmio Turing por sistemas distribuídos)
escreveu um pacote de macros sobre o TeX pra uso próprio, no começo dos anos 80. A ideia: você marca o que cada coisa **é** (isso é uma seção, isso é
uma lista) e o LaTeX decide **como fica** (fonte, tamanho, espaço, número). O "La"
do nome é de Lamport. A versão que se usa hoje, o LaTeX2e, é de 1994, mantida
desde então pelo LaTeX Project.

Fluxo: `main.tex` (texto) → `pdflatex` → `main.pdf`, mais uns arquivos de apoio
(`.aux`, `.log`, `.toc`). O `latexmk` roda o pdflatex quantas vezes forem precisas.

  núcleo    \documentclass, \begin{document}, \section, \tableofcontents: vêm com o LaTeX
  pacote    \usepackage{nome} carrega um pacote: o resto do mundo (tabelas, unidades, ABNT)
  olhe      o .log conta tudo o que aconteceu; erro começa com ! (ou main.tex:N: com -file-line-error)
  exemplo   \section{Material e métodos} em vez de negrito e fonte 14: a revista pediu outro
            modelo? Troca a classe e o preâmbulo, o texto fica igual
  cuidado   Word continua melhor pra texto curto que outra pessoa vai editar no Word.
            O LaTeX brilha em texto longo, com fórmula, referência cruzada e bibliografia

## documentclass · 1994
> etapa: 1
> resumo: a 1ª linha do arquivo: que tipo de documento é (article, report, book)
> papel: uso

Até 1994 era `\documentstyle`. O LaTeX2e trocou por `\documentclass` e criou o
`\usepackage` pra separar o tipo de documento dos acessórios.

  \documentclass[opções]{classe}      ← o tipo de documento
  \usepackage{pacote}                 ← o preâmbulo: o que vem antes do document
  \begin{document}
  ... o texto ...
  \end{document}                      ← o que vier depois disso é ignorado

  classe    article (trabalho, artigo; sem \chapter) · report e book (com \chapter) · beamer (slides)
  classe    opções: 10pt/11pt/12pt (o padrão é 10pt) · a4paper/letterpaper · twocolumn
  classe    a4paper muda a mancha do texto; quem garante a folha do PDF é o pacote geometry
  exemplo   relatório de aula prática: \documentclass[12pt]{article}
            TCC com capítulos: report, ou a classe abntex2 (etapa 7) quando a norma é ABNT
  cuidado   nada de texto antes do \begin{document}: lá é só o preâmbulo (\usepackage e configuração)

## paragrafo · 1981
> etapa: 1
> resumo: linha em branco = parágrafo novo; espaço e Enter soltos não mudam nada
> papel: uso

No TeX, uma linha em branco termina o parágrafo. Vários espaços contam como um,
e uma quebra de linha simples vale um espaço. Você pode escrever uma frase por
linha que o PDF sai igual, e o diff no git fica limpo. O TeX quebra o parágrafo
inteiro de uma vez, procurando o conjunto de quebras que deixa o espaçamento mais
uniforme: é o algoritmo Knuth–Plass, publicado em 1981.

  núcleo    linha em branco (ou \par) = novo parágrafo, com recuo na 1ª linha
  núcleo    \\ quebra a linha sem terminar o parágrafo; \newpage passa pra próxima página
  exemplo   uma frase por linha no Material e métodos: o orientador corrige uma frase
            e o diff mostra só ela; entre um parágrafo e outro, uma linha em branco
  cuidado   \\ no fim de cada parágrafo é o vício mais comum: dá o aviso "Underfull \hbox",
            tira o recuo e briga com o espaçamento. Parágrafo é linha em branco

## comentario · 1978
> etapa: 1
> resumo: % até o fim da linha some do PDF; o texto continua no arquivo
> papel: uso

Desde o TeX de 1978, `%` começa um comentário: dali até o fim da linha o
compilador ignora. Serve pra deixar nota pra você mesmo, desligar um trecho sem
apagar e explicar uma configuração do preâmbulo.

  núcleo    % comenta até o fim da linha · \% escreve o sinal de por cento
  pacote    trecho grande: \usepackage{comment} e \begin{comment} ... \end{comment}
  exemplo   % TODO: conferir a dose com o orientador   ← nota do lado do parágrafo, fora do PDF
            umidade de 13\% nos grãos                 ← o % de verdade, com a barra
  cuidado   o % solto no meio do texto ("50% de desconto") não dá erro nenhum: o resto
            da linha some calado do PDF. Confira o PDF, não só se compilou

## especiais · 1978
> etapa: 1
> resumo: # $ % & _ { } ~ ^ \ têm função no TeX; pra escrever, quase sempre é \ na frente
> papel: uso

O TeX dá uma função a dez caracteres: `\` começa comando, `{ }` agrupa, `$` abre a
matemática, `%` comenta, `&` separa coluna de tabela, `#` é parâmetro de macro,
`_` e `^` são índice e expoente (só dentro da matemática), `~` é espaço que não
quebra linha.

  núcleo    \#  \$  \%  \&  \_  \{  \}       ← barra na frente
  núcleo    \textasciitilde  \textasciicircum  \textbackslash   ← os três que não aceitam a barra
  núcleo    ~ (espaço inquebrável): Fig.~3, R\$~30
  exemplo   umidade de 13\% · custo de R\$~4.500 por hectare · Ensino \& Pesquisa
  cuidado   \\ não é a barra invertida: é quebra de linha. Pra escrever \ use \textbackslash

## section · 1984
> etapa: 1
> resumo: \section{Título}: número, fonte, espaço e sumário saem sozinhos
> papel: uso

Você diz que é uma seção, e o LaTeX numera, escolhe a fonte, põe o espaço e anota
pro sumário. Mudou a ordem das seções? Os números se ajeitam sozinhos.

  núcleo    \section · \subsection · \subsubsection · \paragraph (título dentro do parágrafo)
  núcleo    \section*{...}: sem número e fora do sumário
  núcleo    \addcontentsline{toc}{section}{Título}: põe no sumário uma seção que não tem número
  classe    \chapter só existe em report e book; no article o nível mais alto é \section
  exemplo   \section{Introdução} · \section{Material e métodos} · \subsection{Delineamento experimental}
  cuidado   \textbf{1. Introdução} parece seção no PDF, mas não numera, não entra no sumário
            e não acompanha quando você troca a ordem

## tableofcontents · 1984
> etapa: 1
> resumo: o sumário: uma compilação anota no .toc, a seguinte lê. O latexmk faz as duas
> papel: uso

Cada \section escreve o título e a página no `.aux`; no fim, o LaTeX monta o
`main.toc`. O `\tableofcontents` lê o `.toc` **da compilação anterior**. Por isso
a primeira vez sai vazio, e mudança só aparece na segunda. O `latexmk` (um script
em Perl dos anos 90) percebe e roda de novo sozinho; o `compilar` da arena usa ele.

  núcleo    \tableofcontents · \listoffigures · \listoftables (as três seguem a mesma regra)
  pacote    a palavra "Contents" vem da língua do documento: o babel troca
  exemplo   TCC e relatório de estágio: \tableofcontents logo depois do título
            (artigo de revista não tem sumário)
  cuidado   sumário estranho, com número velho? Apague o .aux e o .toc e compile de novo

## babel · 1989
> etapa: 1
> resumo: a língua do documento: "Sumário" no lugar de "Contents", e a hifenização certa
> papel: uso

O Johannes Braams começou o babel em 1989 pra o mesmo LaTeX servir em várias
línguas. Ele troca as palavras fixas (Contents, Figure, Table, a data do \today)
e as regras de hifenização: sem ele, "informação" é quebrada nas sílabas do inglês.

  pacote    \usepackage[brazil]{babel}: Sumário, Figura, Tabela, data em português
  pacote    [portuguese] é o de Portugal: o sumário vira "Conteúdo"
  pacote    hoje o arquivo já é UTF-8 por padrão: não precisa mais de \usepackage[utf8]{inputenc}
  exemplo   \usepackage[english,brazil]{babel}: todo trabalho em português; o abstract vai em
            \begin{otherlanguage}{english} ... \end{otherlanguage} e hifeniza em inglês
  cuidado   duas línguas no mesmo documento? A última da lista é a principal: [english,brazil]

## geometry · 1996
> etapa: 1
> resumo: margens e tamanho da folha; é ele que manda o PDF sair em A4 em qualquer computador
> papel: uso

Pacote do Hideo Umeki, de 1996 (hoje mantido junto com o David Carlisle). Sem
ele, a margem padrão do article é enorme, e a folha do PDF fica a padrão da
instalação: A4 numa máquina, carta (letter) em outra.

  pacote    \usepackage[a4paper, margin=2.5cm]{geometry}
  pacote    left=3cm, right=2cm, top=3cm, bottom=2cm: as margens da ABNT
  exemplo   margens ABNT do relatório: \usepackage[a4paper, left=3cm, right=2cm, top=3cm, bottom=2cm]{geometry}
  cuidado   o a4paper só na \documentclass muda a mancha do texto; a folha do PDF pode
            continuar a padrão da instalação. Com geometry não tem dúvida

## emph · 1984
> etapa: 2
> resumo: \emph diz "isto é destaque"; o LaTeX escolhe a forma (itálico, ou reto dentro do itálico)
> papel: uso

Na máquina de escrever, destaque era sublinhado; na tipografia, sempre foi o
itálico. O `\emph` vem do LaTeX dos anos 80 e segue a ideia do Lamport: você diz
o que a palavra **é** (destacada), não como ela fica. Por isso ele se adapta:
num texto reto, sai itálico; dentro de um trecho que já é itálico, volta pro
reto, pra continuar se destacando.

  núcleo    \emph{palavra} · {\em palavra} (a forma de declaração, vale até fechar o grupo)
  núcleo    dentro de \textit, de \itshape ou de outro \emph: sai reto
  exemplo   a adubação nitrogenada \emph{não} aumentou a produtividade   ← uma palavra, não a frase
  cuidado   destaque é pra poucas palavras: um parágrafo inteiro em \emph não destaca nada.
            Nome científico e palavra estrangeira são convenção de forma: \textit

## textbf · 1994
> etapa: 2
> resumo: \textbf, \textit, \textsc, \texttt: escolhem a forma da letra, sem dizer por quê
> papel: uso

O TeX de 1978 trocava a fonte com `\bf`, `\it`, `\tt`, que não se somam: `{\bf\it x}`
sai só itálico, porque o segundo troca a fonte inteira. No fim dos anos 80, o
Frank Mittelbach e o Rainer Schöpf criaram o NFSS (New Font Selection Scheme),
que separa família, série (negrito) e forma (itálico). No LaTeX2e de 1994 isso
virou `\textbf{}`, `\textit{}` e companhia, que combinam: `\textbf{\textit{x}}`
sai negrito e itálico.

  núcleo    \textbf negrito · \textit itálico · \textsc Versalete · \texttt máquina de escrever · \textup reto
  núcleo    \bfseries, \itshape: as formas de declaração, pra um ambiente ou grupo inteiro
  exemplo   nome científico, toda hora: \textit{Urochloa brizantha} cv. Marandu (o cv. fica reto)
            negrito quase não aparece no texto corrido: é coisa de título e de cabeçalho de tabela
  cuidado   \bf e \it são do TeX antigo: não se somam e o LaTeX só aceita por compatibilidade.
            E negrito não é título: título é \section

## itemize · 1984
> etapa: 2
> resumo: lista com marcador: \begin{itemize} e um \item por coisa
> papel: uso

Os ambientes de lista são do LaTeX original do Lamport: você diz que é uma lista
e o LaTeX cuida do recuo, do espaço entre itens e do marcador. Cada coisa começa
com `\item`; texto solto dentro da lista dá o erro "Something's wrong--perhaps a
missing \item".

  núcleo    \begin{itemize} \item ... \end{itemize}
  núcleo    lista dentro de lista: o \begin vai dentro de um \item; o marcador muda sozinho (• – * ·), até 4 níveis
  núcleo    \item[--] troca o marcador só daquele item · description: \item[Termo] explicação
  pacote    enumitem (Javier Bezos, anos 2000): \begin{itemize}[noitemsep] cola os itens, label= troca o marcador
  exemplo   material da aula prática: \begin{itemize} \item Trado holandês \item Sacos plásticos ...
            no artigo, quase sempre vira texto corrido: lista é mais de relatório e slide
  cuidado   "- item" digitado no texto não é lista: o LaTeX emenda tudo num parágrafo só

## enumerate · 1984
> etapa: 2
> resumo: lista numerada: o número sai sozinho e se ajeita quando você insere um item
> papel: uso

Mesmo ambiente de lista, com contador: cada `\item` soma um. Inseriu um passo no
meio? Os de baixo renumeram sozinhos. Dentro de outra lista numerada, o formato
muda por nível.

  núcleo    níveis: 1. → (a) → i. → A. (até 4)
  núcleo    \label{x} num \item e \ref{x} no texto: "veja o passo~\ref{x}" acompanha a renumeração
  pacote    enumitem: [label=\alph*)] sai a) b) · [start=5] começa do 5 · [resume] continua a lista anterior
  exemplo   protocolo de laboratório: \item Pese 10~g de solo \label{pesar} ... e no texto
            "repita a partir do passo~\ref{pesar}": inseriu um passo, a referência acompanha
  cuidado   número digitado à mão ("1)", "2.") não renumera: inseriu um passo, conserta tudo na mão

## aspas · 1978
> etapa: 2
> resumo: `` abre e '' fecha; a " reta do teclado sai "fechando" dos dois lados
> papel: base

A máquina de escrever tinha uma aspa só, reta, pra economizar tecla. A
tipografia sempre teve duas, curvas: “ abre e ” fecha. Nas fontes que o Knuth
desenhou pro TeX, dois acentos graves seguidos (``) viram “ e dois apóstrofos
('') viram ”, como uma ligadura. A " reta sai como ” nos dois lados.

  núcleo    ``texto'' → “texto” · `texto' → ‘texto’ (aspas simples, pra citação dentro de citação)
  pacote    csquotes (Philipp Lehman, anos 2000): \enquote{texto} escolhe as aspas da língua e aninha certo
  pacote    com babel em português, a " vira atalho ("- hífen que deixa quebrar, "< e "> pra « »)
  exemplo   no trabalho de verdade: \usepackage{csquotes} no preâmbulo e \enquote{tiririca} no
            texto; ele põe “ ” em português e ‘ ’ dentro de outra citação. Os `` '' são o que tem por baixo
  cuidado   no teclado ABNT2 o acento grave é tecla morta: aperte ` e depois espaço,
            senão ele espera uma vogal (e `a vira à)

## tracos · 1978
> etapa: 2
> resumo: - hífen, -- meia-risca (10–12), --- travessão (—): três traços, três funções
> papel: uso

A tipografia tem três traços de tamanhos diferentes, e o teclado só tem um. O
Knuth resolveu com ligadura nas fontes do TeX: dois hífens seguidos viram a
meia-risca, três viram o travessão.

  núcleo    -   hífen: palavra composta e quebra de sílaba (guarda-chuva)
  núcleo    --  meia-risca: intervalo (9--12h, p.~3--5, 2020--2024)
  núcleo    --- travessão: aposto e diálogo; em português, com espaço dos dois lados
  núcleo    na matemática, $-1$ é o sinal de menos: outro desenho, do tamanho do +
  exemplo   o ensaio --- conduzido em casa de vegetação --- teve quatro repetições
            safras 2023--2025 · páginas 45--52 · doses de 0--120 kg de N por hectare
  cuidado   hífen no lugar de travessão sai curto e parece palavra composta;
            e -- em palavra composta (guarda--chuva) fica errado do outro lado

## til · 1978
> etapa: 2
> resumo: ~ é um espaço que não quebra a linha: R\$~30, Fig.~2, sala~12
> papel: uso

No TeX, o `~` é um "tie" (amarra): um espaço do tamanho normal onde a linha não
pode quebrar. Serve pra número e o que ele acompanha não se separarem. Bônus: o
TeX põe um espaço maior depois do ponto final, achando que a frase acabou; depois
de abreviação no meio da frase ("Fig. 2", "Sr. Silva") o `~` ou o `\ ` corrigem isso.

  núcleo    ~ não quebra · \  (barra e espaço): espaço normal que pode quebrar, depois de abreviação: Sr.\ Silva
  núcleo    \, espaço fino: 10\,kg (o siunitx faz isso sozinho, na etapa 4)
  núcleo    \@ antes do ponto, depois de maiúscula: "feito na USP\@." (aí é fim de frase de verdade)
  exemplo   toda referência a figura e tabela: "como mostra a Figura~\ref{fig:producao}" e "na Tabela~3"
  cuidado   ~ não é pra "dar espaço": vários ~~~ seguidos é gambiarra. Espaço é \quad ou \hspace{1cm}

## maketitle · 1984
> etapa: 2
> resumo: \title, \author e \date no preâmbulo; \maketitle monta o bloco do título
> papel: uso

O mesmo princípio da seção: você diz qual é o título, quem escreveu e a data, e
a classe decide o desenho. Trocar de classe troca o desenho do título sem mexer
numa linha do texto.

  núcleo    \title{...} \author{A \and B} \date{...} no preâmbulo · \maketitle depois do \begin{document}
  núcleo    sem \date sai a data de hoje (\today), que muda a cada compilação · \date{} some com ela
  núcleo    \thanks{...} dentro do \author ou do \title: nota de rodapé (bolsa, e-mail)
  classe    article: título no alto da 1ª página · report e book: página só dele (opções titlepage/notitlepage)
  exemplo   relatório de aula prática: \title{Relatório 3: curva de retenção de água}
            \author{Nome do aluno} \date{} (sem data); o TCC com capa ABNT vem do abntex2
  cuidado   trabalho com capa ABNT não usa o \maketitle: a capa e a folha de rosto vêm do abntex2 (etapa 7)

## math · 1978
> etapa: 3
> resumo: o modo matemático: $…$ no meio da frase, \[…\] destacado; lá dentro é outra língua
> papel: uso

O TeX nasceu pra compor fórmula: Knuth escreveu o programa porque a matemática
do livro dele saiu feia. Dentro de uma fórmula o TeX muda tudo — fonte itálica
pra variável, espaçamento calculado pelo sentido de cada símbolo, `-` virando
sinal de menos de verdade — e por isso você precisa dizer onde a fórmula começa
e onde acaba.

  A área é $a \times b$ metros.        inline: no meio da frase
  \[ a \times b = 24 \]                display: destacada, sozinha, centralizada

A diferença não é só visual: no display o somatório põe os limites em cima e
embaixo, a fração sai em tamanho cheio e o LaTeX pode numerar. No inline tudo é
achatado pra caber na altura da linha.

Lá dentro o espaço que você digita **não vale nada**: `$a+b$` e `$a  +  b$` saem
iguais. E palavra em modo matemático é tratada como variáveis multiplicadas:
`$30 kg$` sai em itálico, com espaço de multiplicação (veja `ficha textmath`).

  núcleo    `$…$` e `$$…$$` são do TeX; `\(…\)` e `\[…\]` são a forma do LaTeX
  olhe      o erro mais comum é `Missing $ inserted`: um `$` que abriu e não fechou
  exemplo   no TCC: "o coeficiente de variação ficou em $8{,}4\%$" inline, e a fórmula
            do modelo em display, numerada, pra poder ser citada no texto
  cuidado   `$$…$$` é TeX puro: no LaTeX ele bagunça o espaçamento antes e depois
            (e o amsmath reclama). Use `\[…\]`

## indices · 1978
> etapa: 3
> resumo: `^` sobe, `_` desce; mais de um caractere pede chave: `x^{10}`, `CO_2`
> papel: uso

Duas teclas, desde o TeX original: `^` põe o que vem depois em cima, `_` põe
embaixo. A pegadinha é que elas pegam **um** caractere só, então o resto escapa.

  $x^2$        x²            $x^{10}$     x¹⁰   (sem a chave sai x¹0)
  $x_i$        xᵢ            $CO_2$       CO₂
  $x_i^2$      xᵢ²           os dois na mesma letra, em qualquer ordem

Só valem em modo matemático: `x^2` no texto corrido dá
`Missing $ inserted`. E "m2" digitado no texto não é expoente nenhum — sai
mesmo, dois ao lado do m.

Regra de bolso: se o que sobe ou desce tem mais de um caractere, põe chave.
Na dúvida, põe chave sempre — `$x^{2}$` é igual a `$x^2$`.

  núcleo    `^` e `_` são do TeX; a chave `{}` é o jeito de agrupar em qualquer lugar do LaTeX
  olhe      `Double superscript` no log = dois `^` seguidos na mesma base (`x^2^3`): falta chave
  exemplo   no relatório: "kg ha$^{-1}$" em vez de "kg/ha", e `$R^2 = 0{,}87$` na
            discussão da regressão
  cuidado   `^` fora da fórmula é erro, e `_` fora dela também: em nome de arquivo
            no texto (`dados_brutos`) o `_` precisa de `\_`

## frac · 1984
> etapa: 3
> resumo: `\frac{de cima}{de baixo}`: fração de verdade, com a barra no lugar
> papel: uso

No TeX puro a fração se escrevia `{a \over b}` — primeiro o numerador, depois o
comando, depois o denominador. O LaTeX trocou por um comando que recebe os dois
como argumento, na ordem de leitura.

  $\frac{1}{3}$ do aluguel        de cima, de baixo
  \[ \frac{a+b}{2} = 7 \]         em display, tamanho cheio
  $\frac{\frac{1}{2}}{3}$         fração dentro de fração (ilegível, mas vale)

Inline a fração encolhe pra caber na linha, e com duas ou três viradas de
tamanho fica difícil de ler. Pra isso o amsmath tem `\dfrac`, que força o
tamanho de display mesmo no meio da frase.

Fração simples de número redondo muitas vezes fica melhor como `1/3` no texto
corrido — a fração montada é pra expressão, não pra "um terço".

  núcleo    `\frac` vem com o LaTeX; `\over` ainda funciona, é TeX de baixo nível
  pacote    `\dfrac` e `\tfrac` (tamanho de display / de texto) vêm do amsmath
  exemplo   no TCC: $\bar{x} = \frac{\sum x_i}{n}$ na definição da média, e `1/3`
            no texto quando é só uma proporção falada
  cuidado   `\frac` inline sai minúsculo, e duas aninhadas ninguém lê: em fórmula
            que importa, use display

## sqrt · 1978
> etapa: 3
> resumo: `\sqrt{x}`: a raiz com o teto que cresce sozinho; `\sqrt[3]{x}` muda o índice
> papel: uso

O radical é o exemplo clássico do que o TeX faz por você: a barra de cima
cresce e se levanta conforme o que está dentro, sem você medir nada.

  $\sqrt{2}$              √2
  $\sqrt{x^2 + y^2}$      o teto cobre a expressão inteira
  $\sqrt[3]{8}$           raiz cúbica: o índice vai no argumento opcional
  $\sqrt{}$ vs $x^{1/2}$  em artigo de estatística o expoente fracionário é comum

O que está dentro das chaves é o que fica debaixo do teto: `$\sqrt{2}x$` é
"raiz de dois, vezes x", e `$\sqrt{2x}$` é "raiz de 2x". A chave é a conta.

  núcleo    `\sqrt` é do TeX; o argumento opcional `[n]` é jeito do LaTeX
  exemplo   no relatório: o desvio padrão como $s = \sqrt{s^2}$, deixando claro
            que é a raiz da variância
  cuidado   o teto não se estica por fórmula quebrada em duas linhas: raiz enorme
            no meio de uma linha estreita fica péssima — prefira display

## amsmath · 1995
> etapa: 3
> resumo: o pacote de matemática da Sociedade Americana de Matemática; na prática, sempre carregado
> papel: base

A American Mathematical Society tinha o próprio sistema de macros (o AMS-TeX,
dos anos 80, do Michael Spivak) pra compor os artigos das revistas dela. Quando
o LaTeX2e saiu, em 1994, a AMS portou aquilo pro novo formato: nasceu o
`amsmath`, lançado em 1995.

Ele não é uma linguagem nova: é o conjunto de ambientes e comandos que o LaTeX
cru não tem, e que qualquer texto com fórmula acaba pedindo.

  \usepackage{amsmath}      a linha que você vai escrever em todo preâmbulo

O que ele traz, e que a trilha usa: `align` (várias equações alinhadas),
`\eqref` (a referência com os parênteses), `\text` (palavra dentro da fórmula),
`\dfrac`, `cases` (função por partes), `\DeclareMathOperator`, e a arrumação do
espaçamento ao redor das fórmulas destacadas.

  pacote    `\usepackage{amsmath}`; vem junto o `amstext`, o `amsbsy` e o `amsopn`
  olhe      `carregou amsmath.sty` no .fls é a prova de que ele entrou mesmo
  exemplo   todo preâmbulo de TCC ou artigo com conta começa com amsmath (e, pra
            símbolo, `amssymb`): é a primeira linha depois da classe
  cuidado   ele não reclama de `$$` nem de `eqnarray`: compila calado e sai torto.
            O amsmath dá ferramenta, não corrige o jeito

## equation · 1984
> etapa: 3
> resumo: a fórmula destacada e numerada; `\label` + `\eqref` pra citar sem escrever o número
> papel: uso

Numerar fórmula à mão é a mesma armadilha de numerar seção à mão: inseriu uma
no meio, todas as citações do texto ficaram erradas. O LaTeX numera e você
aponta por **nome**.

  \begin{equation}\label{eq:media}
  \bar{x} = \frac{1}{n}\sum_{i=1}^{n} x_i
  \end{equation}

  como mostra a \eqref{eq:media}      → como mostra a (1)
  como mostra a Eq.~\ref{eq:media}    → como mostra a Eq. 1  (sem os parênteses)

`equation*` (do amsmath) destaca sem numerar — igual ao `\[…\]`. E a numeração
só acerta na **segunda** compilação: o número viaja pelo `.aux`. O `latexmk`
cuida disso compilando quantas vezes for preciso.

  núcleo    `equation` e `\label`/`\ref` vêm com o LaTeX
  pacote    `\eqref` e `equation*` vêm do amsmath
  olhe      `LaTeX Warning: There were undefined references` = `\label` que não existe,
            ou nome escrito diferente nos dois lugares
  exemplo   no TCC: toda fórmula que o texto cita vira `equation` com `\label{eq:...}`;
            a que só aparece de passagem fica em `\[…\]`
  cuidado   fórmula numerada que ninguém cita é número à toa; e `\label` sem prefixo
            (`eq:`, `fig:`, `tab:`) vira sopa quando o texto cresce

## align · 1995
> etapa: 3
> resumo: várias equações alinhadas no `=` (ou onde você quiser): `&` marca a coluna, `\\` troca de linha
> papel: uso

Passo a passo de conta, uma linha embaixo da outra, alinhado no sinal de igual.
O `&` diz onde alinhar e o `\\` separa as linhas — a mesma dupla da tabela.

  \begin{align}
  s^2 &= \frac{\sum (x_i - \bar{x})^2}{n-1} \\
      &= \frac{12{,}5}{4} = 3{,}125
  \end{align}

Cada linha ganha seu número. `align*` não numera nenhuma, e `\notag` numa linha
específica tira o número só dela. Pra uma conta de várias linhas que é **uma**
equação só, o jeito certo é `equation` + `aligned` dentro: um número para o
bloco todo.

  pacote    amsmath (`align`, `align*`, `aligned`, `\notag`)
  olhe      sem `&` em alguma linha, ela sai colada à esquerda: o alinhamento é por coluna
  exemplo   na dissertação: a dedução do modelo em `align`, com número em cada
            passo que a banca pode querer citar
  cuidado   o `eqnarray` faz parecido e está aposentado há décadas (espaçamento
            errado em volta do `=` e número atropelando a fórmula): use `align`

## sum · 1978
> etapa: 3
> resumo: `\sum_{i=1}^{n}`: operador grande; em display os limites sobem e descem, inline ficam do lado
> papel: uso

O somatório não é um `Σ` digitado: é um operador que o TeX monta junto com os
limites, e o tamanho do símbolo e o lugar dos limites mudam com o modo.

  \[ \sum_{i=1}^{n} x_i \]    display: Σ grande, i=1 embaixo, n em cima
  $\sum_{i=1}^{n} x_i$        inline: Σ menor, limites do lado, pra caber na linha
  \[ \int_0^1 f(x)\,dx \]     a integral é o mesmo mecanismo, e é o contrário:
                              limites do lado mesmo em display

`\limits` e `\nolimits` forçam um ou outro (`$\sum\limits_{i=1}^{n}$` empilha
mesmo inline). O `\,` antes do `dx` é o espaço fino que a convenção pede.

  núcleo    `\sum`, `\prod`, `\int`, `\lim` e os limites por `_`/`^` são do TeX
  olhe      somatório inline empurrando as linhas vizinhas = era pra estar em display
  exemplo   no TCC: a soma de quadrados em display dentro de `equation`, e no texto
            corrido só a referência a ela
  cuidado   `\sum` com limite comprido inline aperta a entrelinha e fica ilegível:
            fórmula com operador grande pede display

## textmath · 1995
> etapa: 3
> resumo: `\text{}` (e `\mathrm{}`) pra palavra e unidade dentro da fórmula, que senão viram variáveis
> papel: uso

Em modo matemático cada letra é uma **variável**: itálica e com espaço de
multiplicação entre elas. Então `$30 kg$` não é "30 kg", é 30 vezes k vezes g —
e sai com a cara disso.

  $30 kg$                  30kg, em itálico, espaçado errado
  $30\ \text{kg}$          30 kg, com o "kg" reto, como texto
  $v_\text{max}$           índice que é palavra, não produto de variáveis
  $\mathrm{e}^{-kt}$       a constante e reta, como manda a norma

`\text` (do amsmath) põe o pedaço de volta no modo texto: fonte do corpo,
espaço normal, acento funcionando. `\mathrm` só troca a fonte pra reta e
continua em modo matemático — serve pra símbolo, não pra frase.

Pra unidade de verdade existe coisa melhor: o `siunitx`, que cuida do espaço,
do expoente e do separador decimal (etapa 4).

  pacote    `\text` vem do amstext, que o amsmath carrega; `\mathrm` é do LaTeX
  olhe      unidade em itálico no PDF é o sintoma: ela ficou em modo matemático nu
  exemplo   no relatório: $\qty{30}{kg\,ha^{-1}}$ com siunitx, ou $30\ \text{kg}$
            quando é uma menção solta
  cuidado   não enfie frase inteira em `\text` dentro de uma fórmula destacada: o
            TeX não quebra linha lá dentro e o texto estoura a margem

## tabular · 1984
> etapa: 4
> resumo: o ambiente da tabela: o preâmbulo diz quantas colunas e o alinhamento de cada uma
> papel: uso

Tabela no LaTeX não se desenha: se declara. A primeira coisa é o **preâmbulo de
colunas** — uma letra por coluna, dizendo o alinhamento. Depois, cada célula
separada por `&` e cada linha terminada em `\\`.

  \begin{tabular}{lrr}        l = esquerda, r = direita, c = centro
  Mês & Consumo & Valor \\
  Janeiro & 12 & 112,50 \\
  \end{tabular}

Texto vai em `l`, número vai em `r` (assim a unidade e a casa decimal ficam
embaixo uma da outra). Centro é pro cabeçalho curto, raramente pro dado.

O LaTeX mede cada coluna pela célula mais larga e monta tudo com a mesma régua.
Não existe "arrastar a borda": se a tabela estourou a margem, o conserto é no
tipo da coluna (`ficha pcolumn`) ou no conteúdo.

  núcleo    `tabular` vem com o LaTeX; `&` e `\\` são do TeX e aparecem também no align
  olhe      `Extra alignment tab` = tem mais `&` na linha do que colunas no preâmbulo
  exemplo   no relatório: a tabela de resultados é `tabular` com `{lrr}` — rótulo à
            esquerda, média e desvio à direita
  cuidado   `tabular` não flutua nem leva legenda sozinho: pra ter "Tabela 1 — …" e
            posição na página ele vai dentro de um `table` (etapa 5)

## hline · 1984
> etapa: 4
> resumo: `\hline` e o `|` do preâmbulo: as grades do LaTeX cru, que a tipografia de tabela abandonou
> papel: base

O LaTeX cru desenha grade: `|` no preâmbulo faz linha vertical, `\hline` faz
horizontal. É o que todo mundo escreve na primeira tabela da vida, porque é o
que a planilha mostra na tela.

  \begin{tabular}{|l|r|}
  \hline
  Mês & Valor \\ \hline
  Janeiro & 112 \\ \hline
  \end{tabular}

O problema é que fica apertado e sujo: as linhas se encostam no texto, a
vertical corta o branco que separa as colunas e nada tem espaço pra respirar.
Os manuais de tabela científica (e as revistas) pedem o contrário: nenhuma
linha vertical, três horizontais, e espaço em volta — é o que o `booktabs` faz.

  núcleo    `\hline`, `|` e `\cline{2-3}` vêm com o LaTeX
  olhe      tabela com grade inteira é a marca de "primeira tabela": o olho cansa antes do dado
  exemplo   quase nunca; sobrevive em formulário e em tabela de aula onde a grade é
            o próprio conteúdo (uma malha pra preencher à mão)
  cuidado   não misture `\hline` com as linhas do booktabs: o espaçamento briga e
            sai grosso e torto

## booktabs · 1995
> etapa: 4
> resumo: três linhas horizontais e nenhuma vertical: o pacote que faz tabela de revista
> papel: uso

O Simon Fear empacotou no `booktabs`, em meados dos anos 90, as regras que os
manuais de tipografia já pediam pra tabela: linha vertical nenhuma, três
horizontais — uma em cima, uma embaixo do cabeçalho, uma no fim —, de
espessuras diferentes e com espaço calculado em volta.

  \begin{tabular}{lrr}
  \toprule
  Mês & Consumo & Valor \\
  \midrule
  Janeiro & 12 & 112,50 \\
  \bottomrule
  \end{tabular}

`\cmidrule(lr){2-3}` faz a linha curta, debaixo de um cabeçalho de grupo (veja
`ficha multicolumn`). E é tudo: o pacote tem quatro comandos e uma opinião.

  pacote    `\usepackage{booktabs}`: `\toprule`, `\midrule`, `\bottomrule`, `\cmidrule`
  olhe      `carregou booktabs.sty` no .fls prova que o pacote entrou
  exemplo   toda tabela de TCC e de artigo: as revistas que aceitam LaTeX pedem
            exatamente esse desenho, e o modelo da ABNT também
  cuidado   os comandos dele substituem o `\hline`, não convivem com ele; e `|` no
            preâmbulo continua desenhando vertical mesmo com booktabs carregado

## multicolumn · 1984
> etapa: 4
> resumo: `\multicolumn{2}{c}{Chuva}`: uma célula que vale por várias, pra cabeçalho de grupo
> papel: uso

Quando duas colunas são duas medidas da mesma coisa, o cabeçalho tem dois
andares: o nome do grupo em cima, abrangendo as duas, e o nome de cada medida
embaixo.

  & \multicolumn{2}{c}{Chuva} \\      quantas colunas, alinhamento, conteúdo
  \cmidrule(lr){2-3}                  a linha curta só debaixo do grupo
  Mês & mm & dias \\

O `\multicolumn` também serve pra fugir do alinhamento da coluna numa célula
só — é assim que se põe um cabeçalho de texto centralizado numa coluna de
número (e é obrigatório em coluna `S` do siunitx, que senão tenta ler o
cabeçalho como número).

  núcleo    `\multicolumn` vem com o LaTeX; `\cmidrule` é do booktabs
  olhe      a conta tem que fechar: as células da linha mais o que o multicolumn
            engole = o número de colunas do preâmbulo
  exemplo   na tabela de resultados: "Produtividade" em cima, "média" e "desvio"
            embaixo, com a linha curta separando
  cuidado   `\multirow` (juntar linhas) é outro pacote e quase sempre piora a
            leitura: antes de juntar vertical, pergunte se a tabela não quer ser duas

## pcolumn · 1984
> etapa: 4
> resumo: `p{4cm}`: coluna com largura fixa, onde o texto quebra em várias linhas
> papel: uso

`l`, `c` e `r` não quebram linha: a célula cresce até onde precisar, e uma
coluna de observação empurra a tabela pra fora da margem (o `Overfull \hbox` do
log). Pra coluna de texto existe o `p`, que recebe uma largura e quebra dentro
dela.

  \begin{tabular}{lp{6cm}}       a 2ª coluna tem 6 cm e quebra o texto
  Lona & chegou rasgada na borda e foi devolvida \\

Variações: `m{}` centraliza vertical, `b{}` alinha pela última linha. E o
`tabularx` dá a coluna `X`, que divide o que sobra da largura total:

  \usepackage{tabularx}
  \begin{tabularx}{\textwidth}{lX}   a coluna X ocupa o resto da linha

  núcleo    `p{}` vem com o LaTeX; `m{}` e `b{}` vêm do `array`
  pacote    `tabularx` (coluna `X`, largura total fixa)
  olhe      `Overfull \hbox` apontando a linha da tabela = ela passou da margem
  exemplo   na tabela de tratamentos do TCC: a coluna "descrição" como `p{7cm}`,
            pro texto quebrar em vez de estourar a página
  cuidado   largura em cm chumbada quebra quando a margem muda (outra classe, outro
            modelo): `X` do tabularx ou `\linewidth` em conta aguentam melhor

## siunitx · 2008
> etapa: 4
> resumo: número e unidade com regra: `\num`, `\unit`, `\qty` cuidam de espaço, expoente e vírgula
> papel: uso

O Joseph Wright escreveu o `siunitx` pra resolver de uma vez o que todo mundo
fazia à mão: espaço certo entre número e unidade (fino e sem quebra), unidade
reta, expoente negativo em vez de barra, milhar e decimal no formato do
documento.

  \qty{30}{\kg\per\hectare}      30 kg ha⁻¹      número + unidade juntos
  \num{12500}                    12 500          separador de milhar
  \unit{\celsius}                °C              só a unidade
  \sisetup{output-decimal-marker={,}}   vírgula decimal, no preâmbulo

Em português a vírgula decimal é a norma, e é o `\sisetup` que resolve isso pro
documento inteiro — em vez de `12{,}5` em cada fórmula.

  pacote    `\usepackage{siunitx}`; `\qty`/`\unit` são a versão 3 (as antigas eram
            `\SI` e `\si`, que ainda funcionam)
  olhe      o `.fls` diz se o siunitx entrou; o `.log` reclama de unidade escrita errada
  exemplo   no TCC de agro: `\qty{2,5}{\tonne\per\hectare}` no texto e coluna `S`
            na tabela — nenhuma unidade digitada à mão
  cuidado   não vem em todo TeX Live mínimo (no Fedora é um pacote à parte); e
            unidade composta se escreve com `\per`, não com "/" digitado

## scolumn · 2008
> etapa: 4
> resumo: a coluna `S` do siunitx: números alinhados pela vírgula decimal, sozinhos
> papel: uso

Coluna `r` alinha pela direita, e aí 112,50 e 98,0 ficam com a vírgula em
lugares diferentes. A coluna `S` do siunitx entende o número e alinha pela
**vírgula**, com o milhar e as casas no formato que você pediu.

  \begin{tabular}{l S[table-format=3.2]}
  \toprule
  Mês & {Valor (R\$)} \\     cabeçalho entre chaves: senão o S tenta ler como número
  \midrule
  Janeiro & 112.50 \\        você digita com ponto; sai com vírgula se o sisetup disser
  Fevereiro & 98.00 \\
  \bottomrule
  \end{tabular}

`table-format=3.2` reserva três dígitos antes e dois depois: a coluna fica com
largura estável mesmo que um valor cresça.

  pacote    siunitx (`S`, `table-format`, `table-align-text-pre`)
  olhe      número fugindo da coluna = `table-format` apertado; cabeçalho explodindo
            = faltou a chave em volta dele
  exemplo   a tabela de médias do relatório: coluna `S` pra cada variável, unidade
            no cabeçalho, nenhum espaço batido à mão
  cuidado   célula que não é número (um "—", um "n.d.", uma letra de significância)
            precisa de chaves ou de `\multicolumn{1}{c}{…}`

## longtable · 1990
> etapa: 4
> resumo: tabela que passa de uma página, repetindo o cabeçalho em cada uma
> papel: uso

`tabular` é uma caixa só: se não cabe na página, ela vaza ou é empurrada
inteira. O `longtable` (do David Carlisle, no pacote `tools`, começo dos anos 90) quebra
a tabela entre páginas e repete o que você marcar como cabeçalho.

  \usepackage{longtable}
  \begin{longtable}{lrr}
  \toprule
  Data & Consumo & Valor \\
  \midrule
  \endhead                     ← tudo acima disso repete em cada página
  2026-01-02 & 12 & 112,50 \\
  ...
  \bottomrule
  \end{longtable}

`\endfirsthead` muda o cabeçalho da primeira página, e `\endfoot` repete um pé.
O número de páginas e as larguras se acertam na segunda compilação (o
`latexmk` já faz isso).

  pacote    `longtable`; combina com booktabs sem problema
  olhe      aviso do longtable no log = as larguras mudaram, precisa de outra passada
  exemplo   o apêndice do TCC com a série de dados mês a mês: 80 linhas, cabeçalho
            repetindo em cada página
  cuidado   não é float: ele não "flutua" pra outra página, fica onde está no
            arquivo, e por isso não entra em `table` (a legenda vai dentro dele)
