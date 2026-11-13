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
