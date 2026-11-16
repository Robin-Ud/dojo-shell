# Fichas da trilha latex

`## nome · ano`, `> etapa: N`, `> resumo:` (uma linha), o texto. Linhas que
começam com `núcleo`, `pacote` ou `classe` dizem de onde o comando vem (o
"POSIX × GNU" do LaTeX); `cuidado` diz quando não usar.

## tex · 1978
> etapa: 1
> resumo: Knuth, 1978: o motor que monta a página. Tudo na trilha roda em cima dele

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
  cuidado   quase ninguém escreve TeX puro: os comandos de baixo nível (\def, \hbox) existem,
            mas no dia a dia você usa o LaTeX, que embrulha isso tudo

## latex · 1984
> etapa: 1
> resumo: Lamport, anos 80: macros sobre o TeX pra você dizer O QUE é, não COMO fica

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
  cuidado   Word continua melhor pra texto curto que outra pessoa vai editar no Word.
            O LaTeX brilha em texto longo, com fórmula, referência cruzada e bibliografia

## documentclass · 1994
> etapa: 1
> resumo: a 1ª linha do arquivo: que tipo de documento é (article, report, book)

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
  cuidado   nada de texto antes do \begin{document}: lá é só o preâmbulo (\usepackage e configuração)

## paragrafo · 1981
> etapa: 1
> resumo: linha em branco = parágrafo novo; espaço e Enter soltos não mudam nada

No TeX, uma linha em branco termina o parágrafo. Vários espaços contam como um,
e uma quebra de linha simples vale um espaço. Você pode escrever uma frase por
linha que o PDF sai igual, e o diff no git fica limpo. O TeX quebra o parágrafo
inteiro de uma vez, procurando o conjunto de quebras que deixa o espaçamento mais
uniforme: é o algoritmo Knuth–Plass, publicado em 1981.

  núcleo    linha em branco (ou \par) = novo parágrafo, com recuo na 1ª linha
  núcleo    \\ quebra a linha sem terminar o parágrafo; \newpage passa pra próxima página
  cuidado   \\ no fim de cada parágrafo é o vício mais comum: dá o aviso "Underfull \hbox",
            tira o recuo e briga com o espaçamento. Parágrafo é linha em branco

## comentario · 1978
> etapa: 1
> resumo: % até o fim da linha some do PDF; o texto continua no arquivo

Desde o TeX de 1978, `%` começa um comentário: dali até o fim da linha o
compilador ignora. Serve pra deixar nota pra você mesmo, desligar um trecho sem
apagar e explicar uma configuração do preâmbulo.

  núcleo    % comenta até o fim da linha · \% escreve o sinal de por cento
  pacote    trecho grande: \usepackage{comment} e \begin{comment} ... \end{comment}
  cuidado   o % solto no meio do texto ("50% de desconto") não dá erro nenhum: o resto
            da linha some calado do PDF. Confira o PDF, não só se compilou

## especiais · 1978
> etapa: 1
> resumo: # $ % & _ { } ~ ^ \ têm função no TeX; pra escrever, quase sempre é \ na frente

O TeX dá uma função a dez caracteres: `\` começa comando, `{ }` agrupa, `$` abre a
matemática, `%` comenta, `&` separa coluna de tabela, `#` é parâmetro de macro,
`_` e `^` são índice e expoente (só dentro da matemática), `~` é espaço que não
quebra linha.

  núcleo    \#  \$  \%  \&  \_  \{  \}       ← barra na frente
  núcleo    \textasciitilde  \textasciicircum  \textbackslash   ← os três que não aceitam a barra
  núcleo    ~ (espaço inquebrável): Fig.~3, R\$~30
  cuidado   \\ não é a barra invertida: é quebra de linha. Pra escrever \ use \textbackslash

## section · 1984
> etapa: 1
> resumo: \section{Título}: número, fonte, espaço e sumário saem sozinhos

Você diz que é uma seção, e o LaTeX numera, escolhe a fonte, põe o espaço e anota
pro sumário. Mudou a ordem das seções? Os números se ajeitam sozinhos.

  núcleo    \section · \subsection · \subsubsection · \paragraph (título dentro do parágrafo)
  núcleo    \section*{...}: sem número e fora do sumário
  núcleo    \addcontentsline{toc}{section}{Título}: põe no sumário uma seção que não tem número
  classe    \chapter só existe em report e book; no article o nível mais alto é \section
  cuidado   \textbf{1. Introdução} parece seção no PDF, mas não numera, não entra no sumário
            e não acompanha quando você troca a ordem

## tableofcontents · 1984
> etapa: 1
> resumo: o sumário: uma compilação anota no .toc, a seguinte lê. O latexmk faz as duas

Cada \section escreve o título e a página no `.aux`; no fim, o LaTeX monta o
`main.toc`. O `\tableofcontents` lê o `.toc` **da compilação anterior**. Por isso
a primeira vez sai vazio, e mudança só aparece na segunda. O `latexmk` (um script
em Perl dos anos 90) percebe e roda de novo sozinho; o `compilar` da arena usa ele.

  núcleo    \tableofcontents · \listoffigures · \listoftables (as três seguem a mesma regra)
  pacote    a palavra "Contents" vem da língua do documento: o babel troca
  cuidado   sumário estranho, com número velho? Apague o .aux e o .toc e compile de novo

## babel · 1989
> etapa: 1
> resumo: a língua do documento: "Sumário" no lugar de "Contents", e a hifenização certa

O Johannes Braams começou o babel em 1989 pra o mesmo LaTeX servir em várias
línguas. Ele troca as palavras fixas (Contents, Figure, Table, a data do \today)
e as regras de hifenização: sem ele, "informação" é quebrada nas sílabas do inglês.

  pacote    \usepackage[brazil]{babel}: Sumário, Figura, Tabela, data em português
  pacote    [portuguese] é o de Portugal: o sumário vira "Conteúdo"
  pacote    hoje o arquivo já é UTF-8 por padrão: não precisa mais de \usepackage[utf8]{inputenc}
  cuidado   duas línguas no mesmo documento? A última da lista é a principal: [english,brazil]

## geometry · 1996
> etapa: 1
> resumo: margens e tamanho da folha; é ele que manda o PDF sair em A4 em qualquer computador

Pacote do Hideo Umeki, de 1996 (hoje mantido junto com o David Carlisle). Sem
ele, a margem padrão do article é enorme, e a folha do PDF fica a padrão da
instalação: A4 numa máquina, carta (letter) em outra.

  pacote    \usepackage[a4paper, margin=2.5cm]{geometry}
  pacote    left=3cm, right=2cm, top=3cm, bottom=2cm: as margens da ABNT
  cuidado   o a4paper só na \documentclass muda a mancha do texto; a folha do PDF pode
            continuar a padrão da instalação. Com geometry não tem dúvida

## emph · 1984
> etapa: 2
> resumo: \emph diz "isto é destaque"; o LaTeX escolhe a forma (itálico, ou reto dentro do itálico)

Na máquina de escrever, destaque era sublinhado; na tipografia, sempre foi o
itálico. O `\emph` vem do LaTeX dos anos 80 e segue a ideia do Lamport: você diz
o que a palavra **é** (destacada), não como ela fica. Por isso ele se adapta:
num texto reto, sai itálico; dentro de um trecho que já é itálico, volta pro
reto, pra continuar se destacando.

  núcleo    \emph{palavra} · {\em palavra} (a forma de declaração, vale até fechar o grupo)
  núcleo    dentro de \textit, de \itshape ou de outro \emph: sai reto
  cuidado   destaque é pra poucas palavras: um parágrafo inteiro em \emph não destaca nada.
            Nome científico e palavra estrangeira são convenção de forma: \textit

## textbf · 1994
> etapa: 2
> resumo: \textbf, \textit, \textsc, \texttt: escolhem a forma da letra, sem dizer por quê

O TeX de 1978 trocava a fonte com `\bf`, `\it`, `\tt`, que não se somam: `{\bf\it x}`
sai só itálico, porque o segundo troca a fonte inteira. No fim dos anos 80, o
Frank Mittelbach e o Rainer Schöpf criaram o NFSS (New Font Selection Scheme),
que separa família, série (negrito) e forma (itálico). No LaTeX2e de 1994 isso
virou `\textbf{}`, `\textit{}` e companhia, que combinam: `\textbf{\textit{x}}`
sai negrito e itálico.

  núcleo    \textbf negrito · \textit itálico · \textsc Versalete · \texttt máquina de escrever · \textup reto
  núcleo    \bfseries, \itshape: as formas de declaração, pra um ambiente ou grupo inteiro
  cuidado   \bf e \it são do TeX antigo: não se somam e o LaTeX só aceita por compatibilidade.
            E negrito não é título: título é \section

## itemize · 1984
> etapa: 2
> resumo: lista com marcador: \begin{itemize} e um \item por coisa

Os ambientes de lista são do LaTeX original do Lamport: você diz que é uma lista
e o LaTeX cuida do recuo, do espaço entre itens e do marcador. Cada coisa começa
com `\item`; texto solto dentro da lista dá o erro "Something's wrong--perhaps a
missing \item".

  núcleo    \begin{itemize} \item ... \end{itemize}
  núcleo    lista dentro de lista: o \begin vai dentro de um \item; o marcador muda sozinho (• – * ·), até 4 níveis
  núcleo    \item[--] troca o marcador só daquele item · description: \item[Termo] explicação
  pacote    enumitem (Javier Bezos, anos 2000): \begin{itemize}[noitemsep] cola os itens, label= troca o marcador
  cuidado   "- item" digitado no texto não é lista: o LaTeX emenda tudo num parágrafo só

## enumerate · 1984
> etapa: 2
> resumo: lista numerada: o número sai sozinho e se ajeita quando você insere um item

Mesmo ambiente de lista, com contador: cada `\item` soma um. Inseriu um passo no
meio? Os de baixo renumeram sozinhos. Dentro de outra lista numerada, o formato
muda por nível.

  núcleo    níveis: 1. → (a) → i. → A. (até 4)
  núcleo    \label{x} num \item e \ref{x} no texto: "veja o passo~\ref{x}" acompanha a renumeração
  pacote    enumitem: [label=\alph*)] sai a) b) · [start=5] começa do 5 · [resume] continua a lista anterior
  cuidado   número digitado à mão ("1)", "2.") não renumera: inseriu um passo, conserta tudo na mão

## aspas · 1978
> etapa: 2
> resumo: `` abre e '' fecha; a " reta do teclado sai "fechando" dos dois lados

A máquina de escrever tinha uma aspa só, reta, pra economizar tecla. A
tipografia sempre teve duas, curvas: “ abre e ” fecha. Nas fontes que o Knuth
desenhou pro TeX, dois acentos graves seguidos (``) viram “ e dois apóstrofos
('') viram ”, como uma ligadura. A " reta sai como ” nos dois lados.

  núcleo    ``texto'' → “texto” · `texto' → ‘texto’ (aspas simples, pra citação dentro de citação)
  pacote    csquotes (Philipp Lehman, anos 2000): \enquote{texto} escolhe as aspas da língua e aninha certo
  pacote    com babel em português, a " vira atalho ("- hífen que deixa quebrar, "< e "> pra « »)
  cuidado   no teclado ABNT2 o acento grave é tecla morta: aperte ` e depois espaço,
            senão ele espera uma vogal (e `a vira à)

## tracos · 1978
> etapa: 2
> resumo: - hífen, -- meia-risca (10–12), --- travessão (—): três traços, três funções

A tipografia tem três traços de tamanhos diferentes, e o teclado só tem um. O
Knuth resolveu com ligadura nas fontes do TeX: dois hífens seguidos viram a
meia-risca, três viram o travessão.

  núcleo    -   hífen: palavra composta e quebra de sílaba (guarda-chuva)
  núcleo    --  meia-risca: intervalo (9--12h, p.~3--5, 2020--2024)
  núcleo    --- travessão: aposto e diálogo; em português, com espaço dos dois lados
  núcleo    na matemática, $-1$ é o sinal de menos: outro desenho, do tamanho do +
  cuidado   hífen no lugar de travessão sai curto e parece palavra composta;
            e -- em palavra composta (guarda--chuva) fica errado do outro lado

## til · 1978
> etapa: 2
> resumo: ~ é um espaço que não quebra a linha: R\$~30, Fig.~2, sala~12

No TeX, o `~` é um "tie" (amarra): um espaço do tamanho normal onde a linha não
pode quebrar. Serve pra número e o que ele acompanha não se separarem. Bônus: o
TeX põe um espaço maior depois do ponto final, achando que a frase acabou; depois
de abreviação no meio da frase ("Fig. 2", "Sr. Silva") o `~` ou o `\ ` corrigem isso.

  núcleo    ~ não quebra · \  (barra e espaço): espaço normal que pode quebrar, depois de abreviação: Sr.\ Silva
  núcleo    \, espaço fino: 10\,kg (o siunitx faz isso sozinho, na etapa 4)
  núcleo    \@ antes do ponto, depois de maiúscula: "feito na USP\@." (aí é fim de frase de verdade)
  cuidado   ~ não é pra "dar espaço": vários ~~~ seguidos é gambiarra. Espaço é \quad ou \hspace{1cm}

## maketitle · 1984
> etapa: 2
> resumo: \title, \author e \date no preâmbulo; \maketitle monta o bloco do título

O mesmo princípio da seção: você diz qual é o título, quem escreveu e a data, e
a classe decide o desenho. Trocar de classe troca o desenho do título sem mexer
numa linha do texto.

  núcleo    \title{...} \author{A \and B} \date{...} no preâmbulo · \maketitle depois do \begin{document}
  núcleo    sem \date sai a data de hoje (\today), que muda a cada compilação · \date{} some com ela
  núcleo    \thanks{...} dentro do \author ou do \title: nota de rodapé (bolsa, e-mail)
  classe    article: título no alto da 1ª página · report e book: página só dele (opções titlepage/notitlepage)
  cuidado   trabalho com capa ABNT não usa o \maketitle: a capa e a folha de rosto vêm do abntex2 (etapa 7)
