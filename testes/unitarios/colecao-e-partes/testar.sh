#!/bin/sh
# Confere a página "A coleção deste livro" contra os números da capa (dados.env) e o ajuste do _quarto.yml que tira o
# número repetido das partes do PDF. Não gera o PDF: o desenho se confere no arquivo gerado.
# Uso: sh testes/unitarios/colecao-e-partes/testar.sh [pasta codigos-fontes]
set -u

raiz=$(CDPATH='' cd -- "$(dirname -- "$0")/../../.." && pwd)
fontes=${1:-$raiz/codigos-fontes}
# shellcheck disable=SC1091
. "$fontes/capa/volume-28/dados.env"
falhas=0

# caso "descrição" arquivo "linha inteira, sem o recuo"
caso() {
  if sed 's/^[[:space:]]*//' "$2" | grep -qxF -e "$3"; then printf 'ok    %s\n' "$1"
  else printf 'FALHA %s\n' "$1"; falhas=$((falhas + 1)); fi
}

pagina="$fontes/colecao.qmd"
caso "página: a coleção com o número da capa" "$pagina" "- **Coleção $COLECAO_NUMERO:** O sistema e as linguagens"
caso "página: a saga com o número da capa" "$pagina" "- **Saga $SAGA_NUMERO:** Histórias dos Ambientes de Execução"
caso "página: o volume com o número da capa e o título" "$pagina" "- **Volume $VOLUME:** A História do .NET: do Windows ao código aberto (este livro)"

yml="$fontes/_quarto.yml"
caso "PDF: a parte entra no sumário sem o número do LaTeX" "$yml" '\renewcommand*{\addparttocentry}[2]{\addtocentrydefault{part}{}{#2}}'
caso "PDF: há o comando que separa a parte do nome" "$yml" '\newcommand{\entreparteenome}{\par\nobreak\vspace{20pt}}'
caso "PDF: liga a sintaxe do LaTeX3" "$yml" '\ExplSyntaxOn'
caso "PDF: a abertura da parte troca o formato" "$yml" '\renewcommand{\partlineswithprefixformat}[3]{'
caso "PDF: a abertura lê o título" "$yml" '\tl_set:Nn \l_tmpa_tl {#3}'
caso "PDF: o ponto vira quebra de linha" "$yml" '\regex_replace_all:nnN {\s*·\s*} {\c{entreparteenome}} \l_tmpa_tl'
caso "PDF: a abertura escreve o título" "$yml" '\tl_use:N \l_tmpa_tl}'
caso "PDF: desliga a sintaxe do LaTeX3" "$yml" '\ExplSyntaxOff'

[ "$falhas" -eq 0 ] || { echo "$falhas falha(s)"; exit 1; }
echo "tudo certo"
