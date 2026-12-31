# Capas alternativas do volume 28

Na reformulação da capa, o Daniel pediu as variantes lado a lado para escolher. A escolhida foi a **A, código real**, na versão em índigo e lilás (**A3**), que foi a capa deste livro (ADR003) até 30/12/2026, quando ele passou ao desenho comum das sagas (ADR006). As outras, inclusive a versão clara da A, ficam aqui, versionadas, para uma troca futura sem refazer o trabalho. A última versão da capa de código real, com a coleção, a saga nova e o número do volume, é a **E**. As prévias das variantes A (A, A2 e A3) desligam as ligaduras da JetBrains Mono, como a E. Todas têm o mesmo esqueleto (título no alto, imagem grande embaixo, faixa da saga fina e autor no pé), 1600 x 2560 px e o subtítulo antigo, "da Origem ao Presente". Nenhuma está pronta para uso: na E falta trocar o subtítulo, e as outras são também anteriores à faixa da coleção e à saga nova.

| Arquivo | O que mostra | Fundo | Situação |
| --- | --- | --- | --- |
| `a-codigo-real` | Programa "Olá, .NET" em CIL, com números de linha, `.entrypoint` em destaque e o `dotnet run` com a saída | off-white `#F7F4EC` | Alternativa: a versão clara, que serve de referência de cores |
| `a3-codigo-real-roxa` | A mesma capa, em índigo e lilás, com as cores deste livro | índigo `#1A0F3D` | Alternativa; foi a escolhida em 20/12/2026, e a E é a versão final dela |
| `a2-codigo-real-ajustada` | A mesma ideia com foco na linha `ldstr "Olá, .NET"`, em fonte grande, e o resto do código discreto | off-white `#F7F4EC` | Descartada: sem o foco, a primeira lê melhor |
| `b-desenho-tecnico` | Cinco faixas empilhadas (C#, Roslyn, CIL, CLR/JIT/GC, sistema operacional) com as chaves de compilação e execução | índigo liso `#1A0F3D` | Alternativa |
| `c-gravura` | Gravura do Magot (*Macaca sylvanus*), em vinheta | creme `#EDE3CC` | Alternativa; exige crédito, veja [CREDITOS.md](CREDITOS.md) |
| `d-degrade-linha-do-tempo` | A capa anterior: tipografia sobre degradê índigo, com a linha do tempo do .NET (ADR001) | degradê índigo `#2B1660`, `#1A0F3D` e `#0F0826` | Alternativa; foi a capa em uso até 20/12/2026 |
| `e-codigo-real-com-colecao` | A A3 com a faixa da coleção no alto, a saga nova e o número do volume (ADR005) | índigo `#1A0F3D` | Alternativa; foi a capa em uso até 30/12/2026, e a prévia é idêntica a ela |

Cada variante tem o SVG (`NOME.svg`) e a prévia (`NOME.jpg`). O roxo do miolo `#5B3BB0` é a cor de família nas capas claras; nas escuras o destaque é o lilás `#B794F6`.

## Como refazer a prévia

```sh
cd codigos-fontes/capa
sh gerar-capa.sh alternativas/c-gravura
```

O script exige macOS (`qlmanage` e `sips`). A `c-gravura.svg` leva a gravura embutida (3,4 MB), então a imagem aparece em qualquer visualizador. Os SVG apontam para as fontes de `../fontes/` por caminho relativo: abertos direto num navegador, com a pasta `capa` servida (por exemplo `python3 -m http.server` dentro de `codigos-fontes/capa`), mostram as fontes certas; num visualizador que não lê arquivo ao lado, o texto cai na fonte padrão. O Quick Look não carrega arquivo externo; por isso o `gerar-capa.sh` troca os caminhos das fontes por dados embutidos antes de exportar o JPEG.

## Para trocar a capa em uso

Adotar uma alternativa é deixar o desenho comum das sagas, e pede uma tarefa própria e um ADR que substitua o [ADR006](../../../documentacoes/registros-de-decisao-de-arquitetura/ADR006-capa-comum-das-sagas.md). Antes, trocar no SVG o subtítulo pelo que vale desde 30/12/2026, "Do Windows ao código aberto", porque a KDP exige que a capa e os metadados coincidam. O arquivo dela já é um SVG completo: o JPEG que o `gerar-capa.sh` faz a partir dele tem o tamanho que a KDP pede. Trocar a capa já enviada à KDP é porta sem volta (veja `documentacoes/publicacao-kdp.md`). A `c-gravura` ainda muda a regra "sem fotografia, ilustração nem logotipo de terceiros" da tabela de decisões da KDP.

## O trecho de CIL

O programa das variantes A segue a forma do exemplo da página "*Ilasm.exe (IL Assembler)*" da documentação da Microsoft (`.entrypoint` dentro do método, `ldstr` e `call void [assembly]System.Console::WriteLine(string)`); a quebra da chamada em duas linhas é só espaço em branco, que o CIL aceita. É um recorte: faltam as diretivas `.assembly` para montá-lo com o `ilasm`. Isso não foi montado nem executado.
