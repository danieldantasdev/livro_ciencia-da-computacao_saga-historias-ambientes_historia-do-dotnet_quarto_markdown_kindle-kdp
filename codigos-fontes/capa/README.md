# Capa e identidade visual dos livros

A capa de cada volume é um SVG gerado a partir de um modelo comum, exportado em JPEG de 1600 x 2560 px (o tamanho ideal da KDP para a capa de e-book, em JPEG ou TIFF e RGB, segundo a página "What criteria does my eBook's cover image need to meet?" da KDP, lida em 16/12/2026). As decisões estão no [ADR003](../../documentacoes/registros-de-decisao-de-arquitetura/ADR003-capa-de-codigo-real.md), que substitui o ADR001 no que toca à capa, e no [ADR005](../../documentacoes/registros-de-decisao-de-arquitetura/ADR005-saga-dos-ambientes-de-execucao.md), que põe a coleção no alto. O desenho é o do repositório central, comum a todos os livros.

## Pastas

- `modelo.svg`: a estrutura fixa da capa (faixa da coleção no alto, título, bloco de código, faixa da saga e autor), com marcas `@@...@@` no lugar do que muda por volume; é cópia do `modelo-da-capa.svg` do repositório central, e a igualdade se confere à mão, porque a regra 9 só confere o `gerar-capa.sh`
- `fontes/`: Source Serif 4, Inter e JetBrains Mono, com as licenças OFL 1.1
- `alternativas/`: as capas deste livro que foram propostas e não entraram (a em uso vem da `a3-codigo-real-roxa`, de que o modelo hoje difere na faixa da coleção, na saga e na falta do número do volume), para uma troca futura (veja o [README dela](alternativas/README.md))
- `volume-a-verificar/`: `dados.env` (textos e cores), `codigo.svg` (o bloco de código da capa, com os números de linha, o destaque e o `dotnet run`) e `capa.jpg` (o resultado)

## Gerar a capa

```sh
cd codigos-fontes/capa
sh gerar-capa.sh volume-a-verificar
```

Para refazer a prévia de uma alternativa: `sh gerar-capa.sh alternativas/b-desenho-tecnico`.

O script é a cópia do `gerar-capa.sh` do repositório central (ADR013) e não se edita aqui. Ele embute as três fontes no SVG e exporta pelo Quick Look do macOS (`qlmanage` e `sips`); em outro sistema, troque essa etapa por outra ferramenta de rasterização. O EPUB não leva a capa dentro (a KDP não converte o arquivo com ela); o JPEG é enviado à parte, na etapa de capa do painel. O PDF, ao contrário, abre com a capa em página inteira: o caminho `capa/volume-a-verificar/capa.jpg` está escrito no `codigos-fontes/_quarto.yml` (bloco `pdf`, no `include-in-header`), e um volume novo muda esse caminho junto. Como o A5 é mais largo que a capa, o mesmo bloco desenha atrás dela um retângulo `#B794F6` com a altura da faixa da coleção (190 de 2560 px), para a faixa ir até a borda da página: se o fundo, o destaque ou a altura da faixa mudar, o bloco muda junto.

O número do volume fica fora da capa até ser definido (tarefa #327): o `VOLUME` do `dados.env` leva só um espaço, porque o script recusa valor vazio. Depois, o número aparece à direita do nome do autor.

## Novo volume

Copie `volume-a-verificar/` para `volume-N/`, mude os textos e as cores (`FUNDO`, `TINTA`, `DESTAQUE`, `FILETE`, `REALCE`, `COMENTARIO` e `NUMERO`) em `dados.env` e escreva o programa do volume em `codigo.svg` (um fragmento SVG, só com os elementos, sem a marca `<svg>`, no sistema de coordenadas de 1600 x 2560 px e na área entre y 980 e 2230; a fonte, o tamanho e o `white-space:pre` vêm da classe `mono`, que todo texto de código leva, e as cores vão pelas classes `dest`, `com`, `num`, `realce`, `tr-dest` e `tr-filete` do modelo, nunca por `@@...@@`, que o fragmento não troca) e rode o script. Envolva todo o `codigo.svg` num `<g style="font-variant-ligatures:none;font-feature-settings:'liga' 0,'calt' 0">`: a JetBrains Mono funde sequências como `++` e `::` num glifo só, o que apaga ou deforma o código da capa (no livro do C#, apagava os quatro sinais de mais; neste, afastava o `::` do CIL). O `dados.env` não é executado: o script lê uma linha `CHAVE="valor"` por vez, com o valor entre aspas duplas, e para com a linha fora desse formato, com a chave que não conhece, com o valor que tenha aspas duplas, barra invertida ou `@@` e com a marca `@@NOME@@` do `modelo.svg` que ele não troca. `$` e crases valem como texto comum.

O layout do `modelo.svg` é fixo: o título tem duas linhas (`TITULO_1` e `TITULO_2`), a 270 px, a partir de x 150, e cada uma tem de caber na largura da capa (1600 px). Um título de volume mais longo que o deste livro estoura a borda sem aviso do script; para um título de três linhas, acrescente uma linha ao `modelo.svg` ou reduza o `font-size` do título, e confira a prévia.

## Paleta do volume [a verificar]

| Uso | Cor |
| --- | --- |
| Fundo (`FUNDO`) | #1A0F3D |
| Texto (`TINTA`) | #F4EFFF |
| Destaque, a cor do volume (`DESTAQUE`), também o fundo da faixa da coleção | #B794F6 |
| Filetes (`FILETE`, menos o da faixa da saga, que usa `DESTAQUE`) e comentário do código (`COMENTARIO`) | #9C8FC4 |
| Números de linha (`NUMERO`) | #6F5FA3 |
| Realce da linha de código (`REALCE`, opacidade do destaque) | 0,16 |
| Roxo do miolo | #5B3BB0 |

O texto da faixa da coleção usa a cor do fundo, com contraste de 7,3 para 1. As cores são próprias de cada livro; o Daniel manteve estas, iguais às do livro do C#, em 28/12/2026 (tarefa #343).

## EPUB com a capa dentro

O EPUB que vai à KDP não leva a capa (decisão "Capa no EPUB", em `documentacoes/publicacao-kdp.md`). Para ler com a capa, `quarto render --to epub -M epub-cover-image:capa/volume-a-verificar/capa.jpg --output-dir _book/com-capa`, dentro de `codigos-fontes/`, gera o mesmo EPUB com o `volume-a-verificar/capa.jpg` dentro, em `_book/com-capa/`. Na release e no CI de cada PR, a entrada `capa-do-epub: capa/volume-a-verificar/capa.jpg` do modelo central faz isso e dá ao arquivo o sufixo `-com-capa`; troque o caminho dessa entrada, no `publicar.yml` e no `livro.yml`, se a capa mudar de lugar.
