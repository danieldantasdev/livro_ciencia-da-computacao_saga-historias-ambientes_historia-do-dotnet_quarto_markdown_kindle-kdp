# Capa e identidade visual dos livros

A capa e a contracapa de cada volume são SVG gerados a partir de modelos comuns, exportados em JPEG: a capa com 1600 x 2560 px (o tamanho ideal da KDP para a capa de e-book, em JPEG ou TIFF e RGB, segundo a página "What criteria does my eBook's cover image need to meet?" da KDP, lida em 16/12/2026) e a contracapa com 1920 x 2560 px, a proporção da tela do Kindle E-reader, com o fundo estendido dos lados. O desenho é comum a todos os livros das sagas: o fundo na cor da coleção, o título grande, o selo com o número do volume e um desenho próprio do livro. A decisão está no [ADR006](../../documentacoes/registros-de-decisao-de-arquitetura/ADR006-capa-comum-das-sagas.md), e o passo a passo completo, com a tabela das cores, a dos tamanhos de letra e as regras do desenho, na seção "Capa" de `documentacoes/livros/README.md` do repositório central.

## Pastas

- `modelo.svg`, `modelo-da-contracapa.svg` e `modelo-da-capa-aberta.svg`: a estrutura fixa da capa, da contracapa e da capa do livro impresso, com marcas `@@...@@` no lugar do que muda por volume; são cópias dos modelos do repositório central (lá, o primeiro se chama `modelo-da-capa.svg`), e a igualdade se confere à mão, porque a regra 9 só confere o `gerar-capa.sh`
- `fontes/`: Source Serif 4, a única que o modelo usa, e Inter e JetBrains Mono, que as capas alternativas usam (a Inter, também as figuras do miolo), com as licenças OFL 1.1
- `alternativas/`: as capas deste livro que não estão em uso, inclusive a de código real, que valeu até 30/12/2026, para uma troca futura (veja o [README dela](alternativas/README.md))
- `volume-28/`: `dados.env` (textos, tamanhos de letra e cor), `desenho.svg` (o desenho do livro, só com os elementos, numa área de 1000 por 800), `capa.jpg` e `contracapa.jpg` (a capa e a contracapa digitais) e as peças do livro impresso: `impressa-aberta.pdf` (a que vai à KDP), `impressa-aberta-linhas.jpg` (só para conferir, com as dobras e o corte), `impressa-frente.jpg`, `impressa-lombada.jpg` e `impressa-contracapa.jpg`

## Gerar a capa

```sh
cd codigos-fontes/capa
sh gerar-capa.sh volume-28
```

Para refazer a prévia de uma alternativa: `sh gerar-capa.sh alternativas/b-desenho-tecnico`.

O script é a cópia do `gerar-capa.sh` do repositório central (ADR013 de lá) e não se edita aqui. Ele põe os textos e o desenho no modelo, embute as fontes e exporta pelo Quick Look do macOS (`qlmanage` e `sips`); em outro sistema, troque essa etapa por outra ferramenta de rasterização. Sem o `desenho.svg`, sem título, sem subtítulo ou sem o texto da contracapa, a capa não sai.

As cinco peças do livro impresso, em A5 e papel creme, só saem com o `PAGINAS` do `dados.env` preenchido; com um espaço, o script avisa que elas ficam de fora. O valor é o do miolo: as páginas do PDF menos a capa e a contracapa (412 menos 2, em 30/12/2026). A largura da lombada sai dele: mudou o número de páginas, trocar o `PAGINAS` e gerar de novo.

O `dados.env` não é executado: o script lê uma linha `CHAVE="valor"` por vez, com o valor entre aspas duplas, e para com a linha fora desse formato, com a chave que não conhece, com o valor que tenha aspas duplas, barra invertida ou `@@` e com a marca `@@NOME@@` do `modelo.svg` que ele não troca. `$` e crases valem como texto comum. O dado que o livro não usa leva um espaço (`" "`), como a segunda linha do subtítulo (`APOIO_2`).

O número do volume aparece no selo (`VOLUME` do `dados.env`, só o número). Ele é fixo: não muda mesmo que a lista do repositório central mude em volta dele (tarefa #327, ADR005). O número da coleção (4) e o da saga (5) são os que o leitor vê, da lista do repositório central; o da saga é a posição dela dentro da coleção.

## Cores

| Uso | Cor | Onde |
| --- | --- | --- |
| Fundo da capa e da contracapa, a cor da coleção "O sistema e as linguagens" | #43256b | `FUNDO` do `dados.env` e, no PDF, `fundocapa` do `_quarto.yml` |
| Textos e a parte principal do desenho | #f1e3bd | modelos e `desenho.svg` |
| Parte secundária do desenho e o que fica por cima das claras | #cdb37c e #2a2013 | `desenho.svg` |
| Roxo do miolo (títulos, links e tabelas) | #5B3BB0 | não entra na capa |

A cor da coleção é igual em todos os livros dela e só muda no repositório central.

## Capa e contracapa no PDF e no EPUB

O PDF abre com a capa e termina com a contracapa, as duas em página inteira. Os caminhos `capa/volume-28/capa.jpg` e `capa/volume-28/contracapa.jpg` estão no `codigos-fontes/_quarto.yml` (bloco `pdf`, no `include-in-header`), e um volume novo muda os dois. Como o A5 é mais largo que a capa, a cor da coleção cobre as sobras dos lados: se o `FUNDO` do `dados.env` mudar, a cor `fundocapa` do mesmo bloco muda junto. A contracapa, ao contrário, é mais larga que o A5, e o PDF corta perto de 5 mm do fundo dela de cada lado.

O EPUB também termina com a contracapa: a chave `contracapa` do `_quarto.yml` diz onde está a imagem, e o `templates/ajustar-epub.sh` a põe na última página, fora do índice, com o texto dela como texto alternativo. A imagem anula as margens de leitura do Kindle (`-amzn-page-align: all`) e enche a tela do E-reader; no Tablet e no Phone, de tela mais comprida, sobra uma faixa branca embaixo.

Sem o arquivo, o livro sai sem a capa ou sem a contracapa, e um caminho errado não dá aviso: abra os dois e confira a primeira e a última página.

## EPUB com a capa dentro

O EPUB que vai à KDP leva a contracapa, mas não a capa (a KDP não converte o arquivo com ela; decisão "Capa no EPUB", em `documentacoes/publicacao-kdp.md`), e o JPEG é enviado à parte, na etapa de capa do painel. Para ler com a capa, `quarto render --to epub -M epub-cover-image:capa/volume-28/capa.jpg --output-dir _book/com-capa`, dentro de `codigos-fontes/`, gera o mesmo EPUB com o `volume-28/capa.jpg` dentro, em `_book/com-capa/`. Na release e no CI de cada PR, a entrada `capa-do-epub: capa/volume-28/capa.jpg` do modelo central faz isso e dá ao arquivo o sufixo `-com-capa`; troque o caminho dessa entrada, no `publicar.yml` e no `livro.yml`, se a capa mudar de lugar.
