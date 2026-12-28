# ADR005: o .NET passa à saga dos ambientes de execução

- **Situação:** Aceito
- **Data:** 2026-12-27

## Contexto

A lista dos livros do repositório central passou a ter três níveis (coleção, saga e volume), e o plano das coleções foi aprovado pelo autor em 27/12/2026. A saga "Histórias das Plataformas e Frameworks", do [ADR004](ADR004-tres-sagas.md), deixou de existir.

## Decisão

*A História do .NET* passa à saga **Histórias dos Ambientes de Execução**, da coleção "O sistema e as linguagens". *A História do C#* continua em **Histórias das Linguagens de Programação**, na mesma coleção.

O número do volume continua como "[a verificar]": a lista do central traz um número provisório, que não é usado no livro.

## Consequências

- Muda o nome da saga no texto, nos metadados, no documento de publicação e no GitHub. O restante do ADR004 continua valendo.
- A capa e a página da coleção no livro dependem de uma decisão do repositório central sobre como a coleção e a saga aparecem; até lá, a capa traz o nome antigo, e o livro não pode ser publicado com ela.
- O nome do repositório e o do GitHub Project continuam com a saga antiga.
