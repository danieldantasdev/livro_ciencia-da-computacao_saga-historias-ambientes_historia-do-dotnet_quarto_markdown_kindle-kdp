# ADR006: a capa passa ao desenho comum das sagas

- **Situação:** Aceito
- **Data:** 2026-12-30
- **Tarefa:** #357

## Contexto

O [ADR003](ADR003-capa-de-codigo-real.md) fixou a capa de código real, em índigo e lilás, e o [ADR005](ADR005-saga-dos-ambientes-de-execucao.md) pôs nela a coleção, a saga nova e o número do volume. Em 30/12/2026 o autor escolheu no repositório central um desenho comum a todos os volumes das sagas (tarefa 431 e versão 2.46.0 de lá), e decidiu que este livro e o do C# também passam para ele. O livro está como rascunho na KDP, e trocar a capa e o subtítulo antes do envio não obriga a refazer nada publicado.

## Opções consideradas

1. **Manter a capa de código real:** já está pronta e é a mais ligada à especialidade do livro, mas deixaria este volume com um desenho diferente do dos outros da saga.
2. **Usar uma gravura de aparência antiga,** como pedia a versão 2.45.0 do repositório central: as quatro imagens feitas para este livro saíram com letras e emblemas inventados, e no mesmo dia o repositório central deixou a gravura.
3. **Passar ao desenho comum, com um desenho próprio em SVG:** dá a mesma cara a todos os volumes, mostra a coleção pela cor e não depende de imagem de fora.

## Decisão

A opção 3. A capa traz, de cima para baixo, sobre a cor da coleção "O sistema e as linguagens", `#43256b`:

- a coleção, com o número dela: "COLEÇÃO 4: O SISTEMA E AS LINGUAGENS";
- o título, "A História do .NET", e o subtítulo, "Do Windows ao código aberto", que substitui "da Origem ao Presente". O repositório central pede um subtítulo próprio de cada livro, que diga de onde a história parte e aonde chega;
- o selo com o número do volume, 28, que o ADR005 fixou;
- o desenho do livro: um gabinete de computador ligado por cabos a um monitor, um computador portátil e um servidor. Ele representa o .NET como o livro o apresenta, um ambiente comum que serve a máquinas e programas diferentes;
- a saga, com o número dela dentro da coleção, "SAGA 5: HISTÓRIAS DOS AMBIENTES DE EXECUÇÃO", e o autor.

A contracapa leva a chamada "Por que o .NET é como é?" e dois parágrafos que só afirmam o que está no livro. Ela é a última página do PDF e do EPUB. O autor escolheu o subtítulo, o desenho e o texto da contracapa em 30/12/2026.

Os três modelos (`modelo.svg`, `modelo-da-contracapa.svg` e `modelo-da-capa-aberta.svg`) são cópias dos do repositório central. O que é deste livro fica em `codigos-fontes/capa/volume-28/`: os textos e a cor no `dados.env`, e o desenho no `desenho.svg`.

## Consequências

- Substitui o ADR003, que trata só da capa, e o que o ADR005 diz do desenho, da arte e das cores dela. O número do volume e a saga do ADR005 não mudam, e o roxo do miolo (`#5B3BB0`), que vem do ADR001, também não.
- A cor da capa deixa de ser própria do livro: é a da coleção, igual em todos os volumes dela, e só muda no repositório central.
- O subtítulo muda na capa, na folha de rosto e nos metadados do livro, onde o subtítulo longo ("Origens, versões, decisões de design, ecossistema e pessoas") sai, no `README.md`, no `CLAUDE.md`, na descrição do repositório no GitHub e no painel da KDP, onde só o Daniel mexe.
- O EPUB que vai à KDP continua sem a capa dentro, mas ganha a contracapa: ele tem de ser gerado de novo e conferido no Kindle Previewer antes do envio.
- A capa de código real fica guardada em `codigos-fontes/capa/alternativas/`, como `e-codigo-real-com-colecao`, com a prévia idêntica à capa que estava em uso. O `codigo.svg` do volume sai, porque o modelo novo não o usa e o desenho dele está nessa alternativa.
- A Inter e a JetBrains Mono continuam em `capa/fontes/`: a capa só usa a Source Serif 4, mas as alternativas usam as três, e as figuras do miolo usam a Inter.
- O volume ganha as cinco peças do livro impresso, que o [ADR001](ADR001-identidade-visual-da-saga.md) deixava para depois: a capa aberta em PDF, a mesma com as linhas de conferência, a frente, a lombada e a contracapa. A largura da lombada depende do número de páginas (`PAGINAS`), e elas se geram de novo quando ele muda.
- Porta sem volta: depois do envio à KDP, nem a capa publicada nem o subtítulo voltam com um revert.
