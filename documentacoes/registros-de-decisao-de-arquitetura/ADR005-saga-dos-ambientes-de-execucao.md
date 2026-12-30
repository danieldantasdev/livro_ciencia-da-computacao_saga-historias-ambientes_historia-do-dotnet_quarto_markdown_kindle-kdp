# ADR005: o .NET passa à saga dos ambientes de execução

- **Situação:** Aceito
- **Data:** 2026-12-27
- **Alterado pelo [ADR006](ADR006-capa-vintage-das-sagas.md):** o desenho, a arte e as cores da capa passam a ser os de lá; a saga e o número do volume continuam os daqui.

## Contexto

A lista dos livros do repositório central passou a ter três níveis (coleção, saga e volume), e o plano das coleções foi aprovado pelo autor em 27/12/2026. A saga "Histórias das Plataformas e Frameworks", do [ADR004](ADR004-tres-sagas.md), deixou de existir.

## Decisão

*A História do .NET* passa à saga **Histórias dos Ambientes de Execução**, da coleção "O sistema e as linguagens". *A História do C#* continua em **Histórias das Linguagens de Programação**, na mesma coleção.

Este livro é o volume **28** da saga, e *A História do C#*, o volume **94** da saga dele: são os números que a lista do central traz, na ordem cronológica dos assuntos. O autor os definiu em 28/12/2026 como fixos: não mudam mesmo que a lista mude em volta deles. O número aparece no texto, nos metadados e na capa, à direita do nome do autor (tarefa #327).

A capa segue o desenho do repositório central, comum a todos os volumes: a coleção numa faixa colorida no alto, o título, a arte do livro, a saga e o autor. Em 28/12/2026 o autor viu três combinações de cores novas (verde-petróleo, âmbar e azul) e preferiu manter as do ADR003, índigo e lilás, iguais às do livro do C#. A arte também continua a do ADR003 (tarefa #343).

## Consequências

- Muda o nome da saga no texto, nos metadados, no documento de publicação e no GitHub, e a descrição do repositório passa a trazer também a coleção. O ADR004 tirou a coleção "Biblioteca de Computação" da capa, dos metadados e do repositório. Agora o repositório (descrição, README e `CLAUDE.md`) passa a trazer outra coleção, "O sistema e as linguagens", no nível acima da saga; ela entra também na capa (tarefa #343) e no miolo, pela página da coleção (tarefa #351), e na KDP a série continua sendo a saga. Muda também o número do volume, que o ADR004 deixava como "[a verificar]". O restante do ADR004 continua valendo.
- O `modelo.svg` passa a ser cópia do `modelo-da-capa.svg` do repositório central, e a linha "Ciência da Computação" sai da capa.
- O repositório e o GitHub Project passam a `livro_ciencia-da-computacao_saga-historias-ambientes_historia-do-dotnet_quarto_markdown_kindle-kdp`. A saga vai abreviada (`saga-historias-ambientes`) porque o nome por extenso passa dos 100 caracteres que o GitHub aceita.
