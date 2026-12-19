# Exemplo de grid FNC no padrão do SGI Imobill

Projeto Delphi pequeno que reproduz, com **dados fictícios**, três telas do SGI Imobill:
a **Consulta Geral** ("Pesquisar") e o **Cadastro Geral** do processo, com as abas Dados,
Histórico e Devedor / Mutuário. O objetivo é mostrar como usamos a **TTMSFNCDataGrid** e o
**TTMSFNCPageControl**. O banco é **SQLite** e todos os dados foram gerados aleatoriamente
(nomes, CPFs, contratos, valores, credores e cartórios).

## O que precisa

| Item | Observação |
|---|---|
| Delphi 12 ou 13 (VCL) | O SGI está no Delphi 13.1 |
| **TMS FNC UI Pack** | `TTMSFNCDataGrid` e `TTMSFNCPageControl`. O SGI usa a 7.3.x |
| FireDAC + SQLite | Já vem com o Delphi |

Não usa Raize, TMS VCL UI Pack, DevExpress nem outro pacote.

## Como abrir

1. Abra o **`ExemploGridSGI.dpr`** (ou o `.dproj`) no Delphi.
2. Compile e rode (F9). O `.exe` sai em `Win32/Debug`.
3. O programa procura, subindo a partir do `.exe`:
   - `dados/DBSGI_Exemplo.db`: se não existir, cria a partir de `dados/criar_banco.sql`;
   - `estilos/*.vsf`: os estilos **Windows11 Polar Dark** e **Polar Light**, os mesmos do SGI,
     carregados em runtime. Não precisa configurar nada no projeto.

Barra lateral da janela principal:

- **Lupa**: volta para a aba Pesquisar.
- **X**: fecha a aba ativa. Cada aba também tem o próprio "×".
- **Sol**: alterna entre tema claro e escuro.
- **Seta circular**: recria o banco a partir do script. As datas voltam a ser relativas a hoje.
- **?**: ajuda.
- **Desligar**: sai.

## Estrutura

```
ExemploGridSGI/
  ExemploGridSGI.dpr / .dproj
  LEIA-ME.md
  estilos/   Windows11_Polar_Dark.vsf, Windows11_Polar_Light.vsf
  dados/     DBSGI_Exemplo.db, criar_banco.sql, gerar_script.py
  src/
    uSGIGridConfig.pas   configurador de grids do SGI (TSGIGrid): CÓPIA da unit real
    uSGIGridZoom.pas     zoom com Ctrl + roda do mouse: CÓPIA da unit real
    uTemaExemplo.pas     estilo VCL, CriarAbas (TTMSFNCPageControl), FormatarColuna,
                         moldura da grid, cores próprias que sobrevivem ao estilo
    uDM.pas / .dfm       conexão SQLite (FireDAC), cria o banco pelo script
    uTDIExemplo.pas      TDI no padrão do TDI.pas do SGI (TTDI / MostrarFormulario / CloseTab)
    uModeloGrid.pas      modelos de grid (SGIGridColuna / SGIGridTemplate / larguras por usuário)
    uPrincipal           barra lateral + abas TDI
    uConsultaGeral       tela Pesquisar, com os painéis "Filtro" e "Modelo de Grid"
    uCadastroGeral       tela do processo
    uCadValAndaCampos    tela "Campos adicionais" (cópia enxuta da do SGI)
```

## O banco (nomes inspirados no DBSGI, simplificados)

| Tabela | O que é |
|---|---|
| `SOLI` | Processo: credor, contrato, imóvel, valores, prazo, cartório, exigência e as flags de situação |
| `SOLIM` | Devedores / mutuários (mutuário, cônjuge, fiador), com documento, profissão e endereço |
| `SOLIA` | Andamentos: lançamento, próximo contato, fase, grupo, responsável, atribuído, documento |
| `RCOC` | Custas lançadas no processo |
| `CLI` | Mensalista (código curto, como no SGI) |
| `IPRO`, `FASE`, `OPE`, `CUSC`, `CARTORIO` | Sub produto, fase, operador, tipo de custa, cartório |
| `SGIGridColuna`, `SGIGridTemplate`, `SGIGridColunaTemplate`, `SGIUsuGridLargura` | Modelos de grid, com as mesmas tabelas e colunas do SGI: catálogo de colunas do módulo (2 = consulta), modelos, colunas de cada modelo na ordem e largura gravada por usuário |
| `SGIValAndaCampos`, `SGIValAndaCamposOpcao`, `SGISOLIValAndaDado` | Campos adicionais, no mesmo desenho dos campos Tipo 2/3/4 do SGI: o campo (2 lista, 3 data, 4 texto), as opções da lista com cor e o valor de cada processo |
| `vwConsultaGeral` | View da consulta: uma linha por processo, com devedor principal, telefones, último andamento, custas em aberto, `QtdDias` (dias até o prazo) e `DiasNaBase` |

Volume: 6 mensalistas, 300 processos, cerca de 500 devedores, 4.700 andamentos e 750 custas.

**Os dados não existem de verdade:**

- CPF e CNPJ são sorteados com o dígito verificador errado de propósito, então nenhum é válido
  na Receita.
- Os telefones usam DDD 00, que não existe.
- Os e-mails usam o domínio `.example`, reservado pela RFC 2606.
- Nomes de pessoas, credores, mensalistas e endereços foram inventados ou sorteados de listas
  de nomes comuns.

## O que olhar no código

### 1. Toda grid é montada pelo `TSGIGrid.Apply` (uSGIGridConfig)

Nenhuma cor, fonte ou altura de linha fica no `.dfm`. A tela só diz quais colunas quer:

```pascal
TSGIGrid.Apply(Grid, gpDefault, 0, [
  TSGIGrid.Col('ID',        70, caLeft, True),   // True = fonte numérica (Consolas)
  TSGIGrid.Col('Situação', 110, caCenter),
  TSGIGrid.Col('Devedor',  240),
  ...
], [goColumnSizing]);
```

O `Apply` resolve, de uma vez, para as seis grids do exemplo:

- fonte e altura de linha calibradas pela resolução do monitor;
- cores do tema claro ou escuro, e zebrado;
- seleção da linha inteira, com a célula em foco mais forte;
- filtro no cabeçalho em português, e ordenação.

Depois do `Apply` vem `PintarMolduraGrid`. O `Apply` não pinta o fundo livre da grid nem as
barras do cabeçalho e do rodapé, que sem esse acerto ficam brancas no tema escuro.

### 2. Cor da linha e etiquetas

- `TSGIGrid.SituacaoDoProcesso` decide a situação a partir de sete campos da SOLI, e
  `TSGIGrid.CorDaSituacao` devolve a cor da fonte da linha inteira. A cor e o texto saem da
  mesma regra.
- Colunas **Situação** e **Dias na base**: o `OnBeforeDrawCell` tira o texto e o
  `OnAfterDrawCell` desenha a etiqueta (`DesenharChipSituacao` / `DesenharChipDias`).
- Histórico: andamento que é **documento** (requerimento, planilha, recibo) sai em verde e em
  negrito, com ✓ e o símbolo de arquivo, como no SGI.

| Situação | Regra | Cor |
|---|---|---|
| Web | `SOLIWEB = 1` | laranja |
| Suspenso | `SOLISuspenso = 99`, ou `= 1`, ou suspensão temporária | roxo |
| Concluído | `SOLIStatus = 100` | azul |
| Cancelado | `SOLICancelamento = 1` | vermelho |
| Em atraso | `QtdDias < 0` | vermelho |
| Vence hoje | `QtdDias = 0` | verde |
| A vencer | o resto | texto normal |

### 3. Número e data guardados como valor: atenção ao `gcsFormatting`

```pascal
FormatarColuna(Grid, COL_VATRASO, gdftFloat, '#,##0.00');
Grid.Floats[COL_VATRASO, R] := Valor;
```

Em runtime não basta preencher `Columns[c].Formatting`. O renderer só aplica o formato se
`gcsFormatting` estiver em `Columns[c].Settings`, e o componente só liga essa marca sozinho
em design-time. Sem ela a data aparece como número (46111) e o valor sai sem separador de
milhar. O `FormatarColuna` (uTemaExemplo) liga os três juntos.

Para ler uma célula numérica, use `Grid.Strings[c, r]`. `Cells[c, r].AsString` dá
`EInvalidCast` quando a célula guarda Integer ou Float.

### 4. Abas com `TTMSFNCPageControl`

**TDI igual ao do SGI** (`uTDIExemplo`, `fPrincipal.FTDI`): mesma API e mesmo comportamento
do `TDI.pas`. A diferença é só o componente: lá é `TRzPageControl`, aqui é o
`TTMSFNCPageControl`.

- `MostrarFormulario(Classe, Multi)`: sem multi-instância, só ativa a aba que já existe. O
  processo abre com multi, um por aba.
- A tela nasce dentro da aba, e o `Caption` dela vira o título.
- O × chama `CloseTab`, que faz `Form.Close`; o form pode recusar.
- As abas internas da tela (Dados / Histórico / ...) são abas normais, sem ×, e fecham junto
  com a aba do TDI.
- Fechou a última aba: a consulta (form padrão) reabre.


Todas as abas (TDI, cadastro, Dados, Histórico) usam `TTMSFNCPageControl`, criado em runtime
pelo `CriarAbas` (uTemaExemplo):

- o `.dfm` tem só **painéis comuns**, um por aba e com `Visible = False`;
- cada painel vai para dentro do `Container` da sua página;
- `AdaptToStyle = True` faz as abas seguirem o Polar Dark / Light;
- no TDI, o "×" de cada aba é do próprio componente (`Options.CloseMode := tcmTab`). O
  `OnBeforeClosePage` devolve `ttcaNone` e fecha a aba fora do evento, com
  `TThread.ForceQueue`.

Na consulta e no cadastro, as abas estão no `.dfm`, com páginas, containers e painéis
editáveis no designer:
- consulta: `pcSub` (Dados / Logs WEB-BI / Importação) e `pcFiltro` (abas do painel de filtro);
- cadastro: `pcAbas`, `pcDadosSub` e `pcHist`.

O código só chama `PrepararAbas`, que põe o título com ícone (o `.dfm` guarda texto simples),
aplica as cores do tema e liga a sincronização das páginas. Só o TDI cria abas em runtime
(`CriarAbas`), porque as abas dele são as telas que a pessoa vai abrindo, como no SGI.

**Duas armadilhas do `TTMSFNCPageControl` em runtime** (as duas tratadas em uTemaExemplo):

- **Página com cor própria:** página criada por `AddPage` nasce com
  `UseDefaultAppearance = False` e ignora o `TabAppearance` (aba branca no tema escuro). No
  `.dfm` o IDE grava `True`.
- **Página que não some:** o componente só esconde a página que estava ativa antes. Uma página
  pode ficar visível por baixo e vazar onde a da frente não cobre. Toda troca de aba passa por
  `MostrarAba` / `OnChangePage`, que deixa visível só a página ativa.

### 5. Estilo VCL e cor própria

As janelas são pintadas pelo VCL Style, e a grid acompanha por **uma flag só**:
`TSGIGrid.DarkMode` (no SGI, `fMenu.bTemaDark`). Nunca decida o tema pelo nome do estilo.

Num controle com cor própria (caixa da situação, texto verde do cabeçalho, rodapé da
consulta), o estilo passa por cima da cor, a não ser que se tire `seFont` (fonte) ou
`seClient` (fundo) do `StyleElements`. É o que fazem `CorDaFonte` e `CorDoFundo`.

### 6. As telas

**Pesquisar (uConsultaGeral)**

- Barra de cima: Mensalista, Sub produto, Filtro por (mutuário, CPF, contrato, protocolo,
  matrícula, ID), Atribuído para e **Template Grid**.
- **Modelo de Grid** (botão ao lado do Template Grid, como o "Criar template para Grid" do
  SGI): painel flutuante com Código, Descrição, Ativo e a lista dupla, com as colunas
  disponíveis de um lado e as do modelo, na ordem, do outro. **Incluir / Alterar** grava em
  `SGIGridTemplate` e `SGIGridColunaTemplate` do mesmo jeito que o SGI: ao alterar, marca as
  colunas com 99 e reativa as que ficaram, com o novo índice. "Template padrão" são todas as
  colunas do catálogo. Campo adicional aparece com ★ na lista.
- **Filtro** (funil, como o `pnlFiltro` do SGI): painel flutuante com as abas:
  - *Filtro normal*: banco / financeira, cartório, filtro por data (lançamento, prazo ou
    cadastro), não mostrar suspenso ou cancelado, somente cancelados, minha lista,
    somente exigências;
  - *Filtro avançado*: situação, fase e prioridade com marcação múltipla, faixa de valor em
    atraso e "campo adicional contém";
  - *Agrupar dados*: até 3 colunas em níveis, com ou sem totais.

  O funil fica vermelho enquanto houver filtro aplicado.
- **Exportar** (menu): Excel (`TTMSFNCDataGridExcelIO`, `.xls`) e PDF (`TTMSFNCDataGridPDFIO`,
  A4 deitado, cabeçalho repetido em toda página). Os dois vão para Downloads e abrem em
  seguida. Só componentes da TMS.
- **Totais por grupo**: quantidade de processos (na coluna ID) e soma de cada coluna de valor
  (`GroupCount` / `GroupSum`).
- Larguras: a ordem de prioridade é a do SGI. Primeiro a que o usuário gravou ("Gravar larguras
  das colunas", no botão direito, em `SGIUsuGridLargura`), depois a do modelo, depois pelo
  conteúdo.
- Sub-abas: Dados, Logs WEB - BI e Importação Custa(s).
- Rodapé: resumo por situação (Em atraso, Vence hoje, A vencer, Suspenso, Cancelado...).
  Clique numa situação para filtrar; "Total" tira o filtro; "Filtro" limpa os filtros do
  cabeçalho da grid.
- Botão direito na grid: abrir cadastro, agrupar pela coluna selecionada (com totais),
  desagrupar, gravar ou voltar larguras, copiar a célula.
- Duplo clique abre o processo numa aba.

**Processo (uCadastroGeral)**

- **Cabeçalho**: caixa colorida da situação ("CANCELAMENTO EM data / quem", ou a situação e o
  prazo) e três linhas: mensalista, sub produto e prioridade; devedor, CPF, cônjuge e data
  de cadastro; cartório e melhor contato.
- **Dados ( F2 )**: grid de devedores, formulário do processo e, à direita, Exigência(s) do
  Cartório e Observação. **Alterar** grava, depois de confirmar (com o Não como padrão).
- **Histórico ( F3 )**: sub-abas Andamento e Custas. Em Andamento há:
  - opções que mudam a grid ao vivo: Fase / Andamento / Status, colunas de BI e os quadros de
    texto embaixo;
  - o complemento e a observação interna do andamento clicado.
- **Devedor / Mutuário**: cartões dos participantes (clique para ver a ficha), ficha
  editável com **Gravar participante** e grid de endereços.
- **Campos adicionais**: um controle por campo criado pelo usuário (lista vira combo, data
  vira seletor com caixa para "vazio", texto vira edit). Grava junto com o **Alterar**, na
  mesma transação, e confere os obrigatórios antes.
- As outras abas existem como no SGI, mas sem conteúdo no exemplo.

**Campos adicionais (uCadValAndaCampos)**, pela barra lateral

Cópia enxuta da tela "Campos por andamento" do SGI, com os mesmos nomes de componente: grid
dos campos, painel de edição (rótulo, tipo, escopo, obrigatório, ativo), botões Incluir /
Alterar / Limpar / Fechar e o painel "Opções da lista", com a cor de cada opção. Ao incluir, o
campo entra no catálogo da consulta (`SGIGridColuna`) e já pode ir para um modelo de grid.
Excluir é desmarcar Ativo, e o valor gravado continua no banco. Ficam de fora o que no SGI
depende de andamento: Objeto, SQL Update, Faixas, documento e vínculos com andamentos.

## Diferenças em relação ao SGI real

- No SGI o catálogo `SGIGridColuna` da consulta tem mais de 150 colunas. Aqui tem 23, mais
  os campos adicionais.
- O usuário "logado" é fixo (`OPE_LOGADO`, em uModeloGrid): vale para a largura por usuário e
  para "Somente minha lista / tarefa".
- No SGI os campos `SGIValAndaCampos` também podem ser por lançamento e ficam ligados a
  andamentos e status. Aqui são sempre por processo, e a chave é `SOLICod` (no SGI, `SOLSCod`).
- A preferência de grid do usuário (zebrado, letra, altura da linha) vem da tabela
  `SGIUsuGridPref` no login. Aqui o zebrado é ligado no `FormCreate` da janela principal.
- O banco real é SQL Server, com muito mais campos. Aqui é SQLite, com nomes simplificados.
- `uSGIGridConfig.pas` e `uSGIGridZoom.pas` são cópias das units do SGI. Na
  `uSGIGridConfig` só o `uses` foi enxugado.
