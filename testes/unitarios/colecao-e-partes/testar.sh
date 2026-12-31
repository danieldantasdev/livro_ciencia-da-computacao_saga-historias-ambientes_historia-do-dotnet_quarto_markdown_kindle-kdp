#!/bin/sh
# Confere a página "A coleção deste livro" contra os números da capa (dados.env) e o ajuste do _quarto.yml que tira o
# número repetido das partes do PDF. Não gera o PDF: o desenho se confere no arquivo gerado.
# Uso: sh testes/unitarios/colecao-e-partes/testar.sh [pasta codigos-fontes]
set -u

raiz=$(CDPATH='' cd -- "$(dirname -- "$0")/../../.." && pwd)
fontes=${1:-$raiz/codigos-fontes}
yml="$fontes/_quarto.yml"
dado() { sed -n "s/^$1=\"\(.*\)\"\$/\1/p" "$fontes/capa/volume-28/dados.env"; }
# campo "nome": o valor entre aspas de uma chave de dois espaços do _quarto.yml
campo() { sed -n "s/^  $1: \"\(.*\)\"\$/\1/p" "$yml"; }
falhas=0

# caso "descrição" arquivo "linha inteira, sem o recuo"
caso() {
  if sed 's/^[[:space:]]*//' "$2" | grep -qxF -e "$3"; then printf 'ok    %s\n' "$1"
  else printf 'FALHA %s\n' "$1"; falhas=$((falhas + 1)); fi
}

pagina="$fontes/colecao.qmd"
titulo="$(campo title): $(campo subtitle | sed 's/^Do /do /')"
# O nome da coleção só existe na capa, em maiúsculas (e sem acento, o que o -i cobre em qualquer locale)
if grep -qixF -e "- **Coleção $(dado COLECAO_NUMERO):** $(dado LINHA_TOPO)" "$pagina"; then echo 'ok    página: a coleção com o número e o nome da capa'
else echo 'FALHA página: a coleção com o número e o nome da capa'; falhas=$((falhas + 1)); fi
caso "página: a saga com o número da capa" "$pagina" "- **Saga $(dado SAGA_NUMERO):** $(campo saga)"
caso "página: o volume com o número da capa e o título" "$pagina" "- **Volume $(dado VOLUME):** $titulo (este livro)"

caso "PDF: a parte entra no sumário sem o número do LaTeX" "$yml" '\renewcommand*{\addparttocentry}[2]{\addtocentrydefault{part}{}{#2}}'
caso "PDF: há o comando que separa a parte do nome" "$yml" '\newcommand{\entreparteenome}{\par\nobreak\vspace{20pt}}'
caso "PDF: liga a sintaxe do LaTeX3" "$yml" '\ExplSyntaxOn'
caso "PDF: a abertura da parte troca o formato" "$yml" '\renewcommand{\partlineswithprefixformat}[3]{'
caso "PDF: a abertura lê o título" "$yml" '\tl_set:Nn \l_tmpa_tl {#3}'
caso "PDF: o ponto vira quebra de linha" "$yml" '\regex_replace_all:nnN {\s*·\s*} {\c{entreparteenome}} \l_tmpa_tl'
caso "PDF: a abertura escreve o título" "$yml" '\tl_use:N \l_tmpa_tl}'
caso "PDF: desliga a sintaxe do LaTeX3" "$yml" '\ExplSyntaxOff'

# A abertura da parte se divide no " · " do título, e o número do LaTeX é descartado
partes=$(grep -c '^ *- part:' "$yml")
certas=$(grep -c '^ *- part: "Parte [IVX][IVX]* · [^"]*"$' "$yml")
if [ "$partes" -gt 0 ] && [ "$partes" = "$certas" ]; then echo 'ok    PDF: toda parte tem a forma "Parte N · Nome"'
else echo 'FALHA PDF: toda parte tem a forma "Parte N · Nome"'; falhas=$((falhas + 1)); fi

[ "$falhas" -eq 0 ] || { echo "$falhas falha(s)"; exit 1; }
echo "tudo certo"
