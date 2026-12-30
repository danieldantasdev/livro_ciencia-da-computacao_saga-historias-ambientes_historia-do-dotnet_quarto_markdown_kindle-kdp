# Capa e identidade visual dos livros

A capa de cada volume é um SVG gerado a partir de um modelo comum, exportado em JPEG de 1600 x 2560 px (o tamanho ideal da KDP para a capa de e-book, em JPEG ou TIFF e RGB, segundo a página "What criteria does my eBook's cover image need to meet?" da KDP, lida em 16/12/2026). O desenho é o vintage, comum a todos os livros das sagas: o alto na cor da coleção, uma gravura própria do livro no meio e o pé em papel envelhecido. A decisão está no [ADR006](../../documentacoes/registros-de-decisao-de-arquitetura/ADR006-capa-vintage-das-sagas.md), e o passo a passo completo, com a tabela das cores e a dos tamanhos de letra, na seção "Capa" de `documentacoes/livros/README.md` do repositório central.

## Pastas

- `modelo.svg`: a estrutura fixa da capa, com marcas `@@...@@` no lugar do que muda por volume; é cópia do `modelo-da-capa.svg` do repositório central, e a igualdade se confere à mão, porque a regra 9 só confere o `gerar-capa.sh`
- `fontes/`: Source Serif 4, a única que o modelo usa, e Inter e JetBrains Mono, que as capas alternativas usam (a Inter, também as figuras do miolo), com as licenças OFL 1.1
- `alternativas/`: as capas deste livro que não estão em uso, inclusive a de código real, que valeu até 30/12/2026, para uma troca futura (veja o [README dela](alternativas/README.md))
- `volume-28/`: `dados.env` (textos, tamanhos de letra e cor), a gravura (`gravura.png` ou `gravura.jpg`), `gravura.md` (o pedido que a gerou, a semente, o tamanho e o gerador) e `capa.jpg` (o resultado)

## Gerar a capa

```sh
cd codigos-fontes/capa
sh gerar-capa.sh volume-28
```

Para refazer a prévia de uma alternativa: `sh gerar-capa.sh alternativas/b-desenho-tecnico`.

O script é a cópia do `gerar-capa.sh` do repositório central (ADR013 de lá) e não se edita aqui. Ele embute no SVG as fontes que o modelo usa e a gravura, e exporta pelo Quick Look do macOS (`qlmanage` e `sips`); em outro sistema, troque essa etapa por outra ferramenta de rasterização. Sem a gravura, com duas gravuras na pasta, sem o `gravura.md` ou com ele por preencher, sem título ou sem subtítulo, a capa não sai. Trocou a gravura, troca o `gravura.md` no mesmo commit.

O `dados.env` não é executado: o script lê uma linha `CHAVE="valor"` por vez, com o valor entre aspas duplas, e para com a linha fora desse formato, com a chave que não conhece, com o valor que tenha aspas duplas, barra invertida ou `@@` e com a marca `@@NOME@@` do `modelo.svg` que ele não troca. `$` e crases valem como texto comum. O dado que o livro não usa leva um espaço (`" "`), como a segunda linha do subtítulo (`APOIO_2`).

O número do volume aparece à direita do nome do autor (`VOLUME` do `dados.env`, "VOL. 28"). Ele é fixo: não muda mesmo que a lista do repositório central mude em volta dele (tarefa #327, ADR005).

## Cores

| Uso | Cor | Onde |
| --- | --- | --- |
| Alto da capa, a cor da coleção "O sistema e as linguagens" | #43256b | `FUNDO` do `dados.env` e, no PDF, `\pagecolor` do `_quarto.yml` |
| Texto do alto | #f1e3bd | `modelo.svg` |
| Papel do pé e texto dele | #e9dbb4 e #2a2013 | `modelo.svg` |
| Roxo do miolo (títulos, links e tabelas) | #5B3BB0 | não entra na capa |

A cor da coleção é igual em todos os livros dela e só muda no repositório central.

## Capa no PDF

O PDF abre com a capa em página inteira: o caminho `capa/volume-28/capa.jpg` está escrito no `codigos-fontes/_quarto.yml` (bloco `pdf`, no `include-in-header`), e um volume novo muda esse caminho junto. Como o A5 é mais largo que a capa, a cor da coleção cobre as sobras dos lados: se o `FUNDO` do `dados.env` mudar, o `\pagecolor` do mesmo bloco muda junto.

## EPUB com a capa dentro

O EPUB que vai à KDP não leva a capa (a KDP não converte o arquivo com ela; decisão "Capa no EPUB", em `documentacoes/publicacao-kdp.md`), e o JPEG é enviado à parte, na etapa de capa do painel. Para ler com a capa, `quarto render --to epub -M epub-cover-image:capa/volume-28/capa.jpg --output-dir _book/com-capa`, dentro de `codigos-fontes/`, gera o mesmo EPUB com o `volume-28/capa.jpg` dentro, em `_book/com-capa/`. Na release e no CI de cada PR, a entrada `capa-do-epub: capa/volume-28/capa.jpg` do modelo central faz isso e dá ao arquivo o sufixo `-com-capa`; troque o caminho dessa entrada, no `publicar.yml` e no `livro.yml`, se a capa mudar de lugar.
