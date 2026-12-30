# ADR006: a capa passa ao desenho vintage das sagas

- **Situação:** Aceito
- **Data:** 2026-12-30
- **Tarefa:** #357

## Contexto

O [ADR003](ADR003-capa-de-codigo-real.md) fixou a capa de código real, em índigo e lilás, e o [ADR005](ADR005-saga-dos-ambientes-de-execucao.md) pôs nela a coleção, a saga nova e o número do volume. Em 30/12/2026 o autor escolheu no repositório central um desenho comum a todos os volumes das sagas, com aparência de livro antigo (tarefa 425 e versão 2.45.0 de lá), e decidiu que este livro e o do C# também passam para ele. O livro está como rascunho na KDP, e trocar a capa antes do envio não obriga a refazer capa publicada.

## Opções consideradas

1. **Manter a capa de código real:** já está pronta e é a mais ligada à especialidade do livro, mas deixaria este volume com um desenho diferente do dos outros da saga.
2. **Passar ao desenho das sagas:** dá a mesma cara a todos os volumes e mostra a coleção pela cor. Pede uma gravura própria, feita num gerador de imagens, com a conferência da imagem e da licença de uso.

## Decisão

A opção 2. De cima para baixo, a capa traz:

- o alto na cor da coleção "O sistema e as linguagens", `#43256b`, com a coleção, o título e o subtítulo;
- a gravura do livro, de ponta a ponta: um gabinete de computador do começo dos anos 2000, ligado por cabos a três máquinas diferentes. Ela representa o .NET como o livro o apresenta, um ambiente comum que serve a programas diferentes;
- o pé em papel envelhecido, com a saga, o autor e o número do volume, "VOL. 28", que o ADR005 fixou.

O `modelo.svg` continua a ser cópia do `modelo-da-capa.svg` do repositório central, e os textos e tamanhos de letra ficam no `dados.env`. A gravura fica em `codigos-fontes/capa/volume-28/`, ao lado do `gravura.md`, que guarda o pedido, a semente, o tamanho e o gerador, para a imagem poder ser refeita.

## Consequências

- Substitui o ADR003, que trata só da capa, e o que o ADR005 diz do desenho, da arte e das cores dela. O número do volume e a saga do ADR005 não mudam, e o roxo do miolo (`#5B3BB0`), que vem do ADR001, também não.
- A cor do alto deixa de ser própria do livro: é a da coleção, igual em todos os volumes dela, e só muda no repositório central.
- A capa de código real fica guardada em `codigos-fontes/capa/alternativas/`, como `e-codigo-real-com-colecao`, com a prévia idêntica à capa que estava em uso. O `codigo.svg` do volume sai, porque o modelo novo não o usa e o desenho dele está nessa alternativa.
- A Inter e a JetBrains Mono continuam em `capa/fontes/`: a capa só usa a Source Serif 4, mas as alternativas usam as três, e as figuras do miolo usam a Inter.
- O PDF abre com a capa sobre a cor da coleção, que cobre as sobras dos lados, e deixa de prolongar a faixa lilás.
- A ficha da KDP muda junto: a descrição da capa e a ferramenta informada para as imagens.
- Porta sem volta: depois do envio à KDP, a capa publicada não volta com um revert.
