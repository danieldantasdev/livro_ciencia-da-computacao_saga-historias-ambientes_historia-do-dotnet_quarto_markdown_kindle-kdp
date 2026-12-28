# ADR005: o .NET passa à saga dos ambientes de execução

- **Situação:** Aceito
- **Data:** 2026-12-27

## Contexto

A lista dos livros do repositório central passou a ter três níveis (coleção, saga e volume), e o plano das coleções foi aprovado pelo autor em 27/12/2026. A saga "Histórias das Plataformas e Frameworks", do [ADR004](ADR004-tres-sagas.md), deixou de existir.

## Decisão

*A História do .NET* passa à saga **Histórias dos Ambientes de Execução**, da coleção "O sistema e as linguagens". *A História do C#* continua em **Histórias das Linguagens de Programação**, na mesma coleção.

O número do volume continua como "[a verificar]": a lista do central traz um número provisório, que não é usado no livro.

## Consequências

- Muda o nome da saga no texto, nos metadados, no documento de publicação e no GitHub, e a descrição do repositório passa a trazer também a coleção. O ADR004 tirou a coleção "Biblioteca de Computação" da capa, dos metadados e do repositório. Agora o repositório (descrição, README e `CLAUDE.md`) passa a trazer outra coleção, "O sistema e as linguagens", no nível acima da saga; a coleção não entra na capa nem nos metadados por este registro. O restante do ADR004 continua valendo.
- A capa e a página da coleção no livro dependem de uma decisão do repositório central sobre como a coleção e a saga aparecem; até lá, a capa traz o nome antigo, e o livro não pode ser publicado com ela.
- O repositório e o GitHub Project passam a `livro_ciencia-da-computacao_saga-historias-ambientes_historia-do-dotnet_quarto_markdown_kindle-kdp`. A saga vai abreviada (`saga-historias-ambientes`) porque o nome por extenso passa dos 100 caracteres que o GitHub aceita.
