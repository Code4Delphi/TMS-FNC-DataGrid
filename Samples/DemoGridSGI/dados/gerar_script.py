# -*- coding: utf-8 -*-
"""
Gera dados/criar_banco.sql e dados/DBSGI_Exemplo.db com dados FICTICIOS.

Nao e' preciso rodar: os dois arquivos ja vao prontos na pasta. Fica aqui so'
para quem quiser mudar a quantidade de registros. O programa Delphi tambem
recria o banco sozinho a partir do criar_banco.sql (botao "Recriar banco").

As datas usam date('now', ...) / datetime('now', ...) do SQLite, entao a
situacao (Em Dia, A Vencer, Em Atraso) continua coerente no dia em que o
banco for recriado.
"""
import os
import random
import sqlite3

random.seed(2026)
AQUI = os.path.dirname(os.path.abspath(__file__))
QTD_PROCESSOS = 300

NOMES = ["ANA", "BRUNO", "CARLA", "DIEGO", "ELAINE", "FABIO", "GISELE", "HEITOR",
         "IARA", "JOAO", "KARINA", "LEANDRO", "MARINA", "NELSON", "OLIVIA",
         "PAULO", "RAFAEL", "SABRINA", "TIAGO", "VITOR", "PATRICIA", "RODRIGO",
         "SIMONE", "GUSTAVO", "LARISSA", "MARCELO", "RENATA", "FERNANDO", "JULIANA",
         "ADRIANO", "BEATRIZ", "CLAUDIO", "DANIELA", "EDUARDO", "FLAVIA"]
SOBRENOMES = ["SILVA", "SOUZA", "OLIVEIRA", "PEREIRA", "COSTA", "RODRIGUES",
              "ALMEIDA", "NASCIMENTO", "LIMA", "ARAUJO", "FERNANDES", "CARVALHO",
              "GOMES", "MARTINS", "ROCHA", "RIBEIRO", "BARBOSA", "TEIXEIRA",
              "MOREIRA", "CARDOSO", "MENDES", "FREITAS", "VIEIRA", "MONTEIRO"]
RUAS = ["RUA DAS ACACIAS", "AVENIDA CENTRAL", "RUA DO COMERCIO", "RUA SETE DE SETEMBRO",
        "AVENIDA DAS PALMEIRAS", "RUA JOAO PESSOA", "QUADRA 12 CONJUNTO B",
        "RUA DAS ORQUIDEAS", "AVENIDA BRASIL", "RUA SANTOS DUMONT", "ALAMEDA DOS IPES",
        "LOTE 7, CHACARA DAS FLORES, ZONA RURAL"]
BAIRROS = ["CENTRO", "JARDIM AMERICA", "VILA NOVA", "SETOR SUL", "BELA VISTA",
           "BOA ESPERANCA", "INDUSTRIAL", "SANTA LUZIA", "AGUAS CLARAS"]
CIDADES = [("BRASILIA", "DF"), ("GOIANIA", "GO"), ("ANAPOLIS", "GO"),
           ("BELO HORIZONTE", "MG"), ("UBERLANDIA", "MG"), ("SAO PAULO", "SP"),
           ("CAMPINAS", "SP"), ("CURITIBA", "PR"), ("SALVADOR", "BA"),
           ("RECIFE", "PE"), ("PALMAS", "TO"), ("TAGUATINGA", "DF")]
EST_CIVIL = ["Solteiro(a)", "Casado(a)", "Divorciado(a)", "Viúvo(a)", "União estável"]
REGIMES = ["Comunhão parcial de bens", "Comunhão universal de bens", "Separação total de bens"]
PROFISSOES = ["Comerciante", "Professor(a)", "Engenheiro(a)", "Autônomo(a)", "Servidor(a) público(a)",
              "Motorista", "Enfermeiro(a)", "Advogado(a)", "Vendedor(a)", "Aposentado(a)"]

# Mensalista = codigo curto, como no SGI; credor = razao social
MENSALISTAS = [(1, "AURORACRED", "11.111.111/0001-11"),
               (2, "HORIZONTE", "22.222.222/0001-22"),
               (3, "VALEVERDE", "33.333.333/0001-33"),
               (4, "MONTEAZUL", "44.444.444/0001-44"),
               (5, "PLANALTO", "55.555.555/0001-55"),
               (6, "DEMONSTRA", "66.666.666/0001-66")]
# Credores: razao social e endereco inventados; o CNPJ e' sorteado com digito
# verificador ERRADO de proposito (cnpj_ficticio), entao nao existe na Receita.
CREDORES_BASE = [  # nome, endereco
    ("ADMINISTRADORA AURORA DE CONSORCIOS S.A", "AVENIDA DAS NACOES, 100, SALA 12, BRASILIA/DF"),
    ("BANCO HORIZONTE S.A", "RUA DO HORIZONTE, 1000, SAO PAULO/SP"),
    ("VALE VERDE ADMINISTRADORA DE CONSORCIOS LTDA", "RUA DAS FLORES, 210, GOIANIA/GO"),
    ("COOPERATIVA DE CREDITO MONTE AZUL", "AVENIDA DO MONTE AZUL, 455, BELO HORIZONTE/MG"),
    ("COMPANHIA IMOBILIARIA PLANALTO", "RUA DO PLANALTO, 6, BRASILIA/DF"),
    ("FINANCEIRA DEMONSTRACAO S.A", "RUA DO EXEMPLO, 1, CURITIBA/PR")]
PRODUTOS = [(1, "Consolidação"), (2, "Intimação"), (3, "Leilão"),
            (4, "Averbação"), (5, "Notificação Extrajudicial")]
FASES = [(1, "Conformidade e Distribuição"), (2, "Protocolo"), (3, "Intimação"),
         (4, "Purga da mora"), (5, "Consolidação"), (6, "Leilão"), (7, "Encerramento")]
OPERADORES = [(1, "AUTOMATICA", "Robô de integração"), (2, "ANA.PAULA", "Ana Paula Moreira"),
              (3, "BRUNO.LIMA", "Bruno Lima Costa"), (4, "CARLA.MENDES", "Carla Mendes Rocha"),
              (5, "DIEGO.ROCHA", "Diego Rocha Alves"), (6, "ELAINE.COSTA", "Elaine Costa Dias"),
              (7, "FABIO.TEIXEIRA", "Fabio Teixeira Lopes")]
CUSTAS = [(1, "Prenotação"), (2, "Certidão de matrícula"), (3, "Intimação pessoal"),
          (4, "Edital"), (5, "ITBI"), (6, "Averbação da consolidação"),
          (7, "Diligência"), (8, "Taxa de leilão")]
CARTORIOS = [(401, "1º OFÍCIO DE REGISTRO DE IMÓVEIS"), (402, "2º OFÍCIO DE REGISTRO DE IMÓVEIS"),
             (403, "SERVIÇO NOTARIAL E REGISTRAL DE IMÓVEIS, TÍTULOS E DOCUMENTOS"),
             (404, "CARTÓRIO ÚNICO DE REGISTRO DE IMÓVEIS")]
EXIGENCIAS = ["", "", "Apresentar certidão de casamento atualizada do devedor.",
              "Complementar os emolumentos e informar a conta para o depósito.",
              "Corrigir a qualificação do cônjuge no requerimento.",
              "Juntar planilha de débito assinada pelo credor."]

# Linha do tempo de um processo: (fase, descricao, grupo, documento?)
# documento = 1 -> linha verde em negrito no historico (requerimento, planilha...)
LINHA_DO_TEMPO = [
    ("", "Cadastrado -", "", 0),
    ("Conformidade e Distribuição", "Documentação em análise", "CONFORMIDADE", 0),
    ("", "Planilha de débito", "", 1),
    ("Conformidade e Distribuição", "Requerimento disponível para envio", "CONFORMIDADE", 0),
    ("", "CRI - Requerimento inicial", "", 1),
    ("Conformidade e Distribuição", "Requerimento enviado", "CARTORIAL", 0),
    ("Protocolo", "Documentação prenotada no CRI", "CARTORIAL", 0),
    ("Protocolo", "Documentação recepcionada no cartório. Em análise", "CARTORIAL", 0),
    ("", "Exigência", "", 1),
    ("Protocolo", "Exigência recepcionada e em análise", "CARTORIAL", 0),
    ("", "CRI - Requerimento Cumprimento Exigência", "", 1),
    ("Protocolo", "Exigência providenciada e encaminhada ao CRI", "CARTORIAL", 0),
    ("", "Recibo", "", 1),
    ("Intimação", "Documentação de intimação recepcionada pelo CRI", "CARTORIAL", 0),
    ("Intimação", "Documentação de intimação recepcionada no RTD.", "CARTORIAL", 0),
    ("Intimação", "Diligências de intimação em cumprimento", "CARTORIAL", 0),
    ("", "Planilha de débito", "", 1),
    ("Intimação", "Diligências de intimação em cumprimento", "CARTORIAL", 0),
    ("Purga da mora", "Prazo de purga em andamento", "CARTORIAL", 0),
    ("Consolidação", "Guia de ITBI emitida", "CARTORIAL", 0),
    ("Consolidação", "Consolidação averbada", "CARTORIAL", 0),
]
CANCELAMENTO = [
    ("Intimação", "Processo suspenso a pedido do cliente", "CARTORIAL", 0),
    ("Intimação", "Cancelamento solicitado pelo cliente", "CANCELAMENTO", 0),
    ("", "CRI - Requerimento Cancelamento", "", 1),
    ("Intimação", "Cancelamento enviado ao cartório", "CANCELAMENTO", 0),
]


def q(v):
    if v is None:
        return "NULL"
    if isinstance(v, (int, float)):
        return str(v)
    if isinstance(v, str) and (v.startswith("date(") or v.startswith("datetime(")):
        return v
    return "'" + str(v).replace("'", "''") + "'"


def dia(n):
    return f"date('now', '{n:+d} days')"


def momento(n, segundos):
    return f"datetime('now', 'start of day', '{n:+d} days', '+{segundos} seconds')"


def _dv(nums, pesos):
    r = sum(n * p for n, p in zip(nums, pesos)) % 11
    return 0 if r < 2 else 11 - r


def cpf():
    """CPF com o 2o digito verificador ERRADO de proposito: nunca e' um CPF real."""
    d = [random.randint(0, 9) for _ in range(9)]
    d1 = _dv(d, range(10, 1, -1))
    d2 = (_dv(d + [d1], range(11, 1, -1)) + 1 + random.randint(0, 8)) % 10   # nunca o certo
    d += [d1, d2]
    return "%d%d%d.%d%d%d.%d%d%d-%d%d" % tuple(d)


def cnpj_ficticio():
    """CNPJ com o 2o digito verificador ERRADO de proposito: nunca e' um CNPJ real."""
    d = [random.randint(0, 9) for _ in range(8)] + [0, 0, 0, 1]
    d1 = _dv(d, [5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2])
    d2 = (_dv(d + [d1], [6, 5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2]) + 1 + random.randint(0, 8)) % 10
    d += [d1, d2]
    return "%d%d.%d%d%d.%d%d%d/%d%d%d%d-%d%d" % tuple(d)


def fone():
    """DDD 00 nao existe: o numero nao liga para ninguem."""
    return "(00) 9%04d-%04d" % (random.randint(1000, 9999), random.randint(1000, 9999))


# CNPJ de cada credor sorteado uma vez (depois do seed, sempre o mesmo).
CREDORES = [(n, cnpj_ficticio(), e) for n, e in CREDORES_BASE]


def nome():
    return "%s %s %s" % (random.choice(NOMES), random.choice(SOBRENOMES), random.choice(SOBRENOMES))


L = ["""-- ============================================================================
-- Banco de EXEMPLO (SQLite) com dados FICTICIOS - nenhum dado real.
-- Nomes de tabela e coluna inspirados no DBSGI (SOLI, SOLIM, SOLIA, CLI, IPRO,
-- OPE, CUSC, RCOC), simplificados para o exemplo.
-- Gerado por gerar_script.py. Datas relativas a date('now').
-- ============================================================================
PRAGMA foreign_keys = ON;

DROP VIEW  IF EXISTS vwConsultaGeral;
DROP TABLE IF EXISTS SGIUsuGridLargura;
DROP TABLE IF EXISTS SGIGridColunaTemplate;
DROP TABLE IF EXISTS SGIGridTemplate;
DROP TABLE IF EXISTS SGIGridColuna;
DROP TABLE IF EXISTS SGISOLIValAndaDado;
DROP TABLE IF EXISTS SGIValAndaCamposOpcao;
DROP TABLE IF EXISTS SGIValAndaCampos;
DROP TABLE IF EXISTS RCOC;
DROP TABLE IF EXISTS SOLIA;
DROP TABLE IF EXISTS SOLIM;
DROP TABLE IF EXISTS SOLI;
DROP TABLE IF EXISTS CARTORIO;
DROP TABLE IF EXISTS CUSC;
DROP TABLE IF EXISTS FASE;
DROP TABLE IF EXISTS OPE;
DROP TABLE IF EXISTS IPRO;
DROP TABLE IF EXISTS CLI;

-- Mensalista (cliente que contrata) - codigo curto, como no SGI
CREATE TABLE CLI (
  CLICod      INTEGER PRIMARY KEY,
  CLINome     VARCHAR(120) NOT NULL,
  CLIFJ       VARCHAR(20)            -- CPF ou CNPJ no mesmo campo, como no DBSGI
);

-- Produto / sub produto
CREATE TABLE IPRO (
  IPROCod     INTEGER PRIMARY KEY,
  IPRODesc    VARCHAR(80) NOT NULL
);

-- Fase do processo
CREATE TABLE FASE (
  FaseCod     INTEGER PRIMARY KEY,
  FaseDesc    VARCHAR(80) NOT NULL
);

-- Operador (usuario): login em maiusculas e nome
CREATE TABLE OPE (
  OPECod      INTEGER PRIMARY KEY,
  OPELogin    VARCHAR(40) NOT NULL,
  OPENome     VARCHAR(80) NOT NULL
);

-- Tipo de custa
CREATE TABLE CUSC (
  CUSCCod     INTEGER PRIMARY KEY,
  CUSCDes     VARCHAR(80) NOT NULL
);

-- Cartorio de registro de imoveis
CREATE TABLE CARTORIO (
  CartorioCod   INTEGER PRIMARY KEY,
  CartorioNome  VARCHAR(150) NOT NULL
);

-- Processo (solicitacao)
CREATE TABLE SOLI (
  SOLICod                  INTEGER PRIMARY KEY,
  CLICod                   INTEGER NOT NULL REFERENCES CLI(CLICod),
  IPROCod                  INTEGER NOT NULL REFERENCES IPRO(IPROCod),
  FaseCod                  INTEGER NOT NULL REFERENCES FASE(FaseCod),
  OPECod                   INTEGER REFERENCES OPE(OPECod),     -- tarefa / responsavel
  CartorioCod              INTEGER REFERENCES CARTORIO(CartorioCod),
  SOLICredor               VARCHAR(120),
  SOLICredorCNPJ           VARCHAR(20),
  SOLICredorEndereco       VARCHAR(150),
  SOLIContrato             VARCHAR(30),
  SOLIProtocolo            VARCHAR(30),
  SOLIMatricula            VARCHAR(20),
  SOLIRegistro             VARCHAR(20),
  SOLISubtipoBem           VARCHAR(20),
  SOLIClassifImovel        VARCHAR(20),
  SOLICondominio           INTEGER DEFAULT 0,
  SOLIEndereco             VARCHAR(150),
  SOLINumero               VARCHAR(10),
  SOLIComplemento          VARCHAR(60),
  SOLIBairro               VARCHAR(60),
  SOLICidade               VARCHAR(60),
  SOLIUF                   CHAR(2),
  SOLICEP                  VARCHAR(10),
  SOLIValorAvaliacao       NUMERIC(15,2) DEFAULT 0,
  SOLIValorDeclarado       NUMERIC(15,2) DEFAULT 0,
  SOLIValorAtraso          NUMERIC(15,2) DEFAULT 0,
  SOLIDiasAtraso           INTEGER DEFAULT 0,
  SOLIQtdParcelas          INTEGER DEFAULT 0,
  SOLIPrimeiroVencimento   DATE,
  SOLIDataContrato         DATE,
  SOLINumCliente           VARCHAR(20),
  SOLITipoContrato         VARCHAR(40),
  SOLIMelhorContato        VARCHAR(20),
  SOLIDataCadastro         DATETIME,
  SOLIDataLancamento       DATE,
  SOLIPrazo                DATE,
  SOLIPrioridade           VARCHAR(10),
  SOLIWEB                  INTEGER DEFAULT 0,   -- 1 = veio do portal (Web)
  SOLISuspenso             INTEGER DEFAULT 0,   -- 1 ou 99 = suspenso
  SOLIStatus               INTEGER DEFAULT 0,   -- 100 = concluido
  SOLICancelamento         INTEGER DEFAULT 0,   -- 1 = cancelado
  SOLISuspensaoTemporaria  INTEGER DEFAULT 0,
  SOLIDeleted              INTEGER DEFAULT 0,
  SOLIDataSituacao         DATETIME,            -- quando ficou cancelado/suspenso/concluido
  SOLIOPESituacao          INTEGER REFERENCES OPE(OPECod),
  SOLIExigencia            TEXT,                -- exigencia(s) do cartorio
  SOLIObs                  TEXT
);

-- Devedores / mutuarios do processo
CREATE TABLE SOLIM (
  SOLIMCod            INTEGER PRIMARY KEY,
  SOLICod             INTEGER NOT NULL REFERENCES SOLI(SOLICod) ON DELETE CASCADE,
  SOLIMPessoa         VARCHAR(10) DEFAULT 'Física',
  SOLIMNome           VARCHAR(120) NOT NULL,
  SOLIMCPF            VARCHAR(20),
  SOLIMDocumento      VARCHAR(30),
  SOLIMSexo           CHAR(1),
  SOLIMQualificacao   VARCHAR(20),     -- Mutuario / Conjuge / Fiador
  SOLIMEstCivil       VARCHAR(20),
  SOLIMRegime         VARCHAR(40),
  SOLIMProfissao      VARCHAR(40),
  SOLIMNacionalidade  VARCHAR(20),
  SOLIMConjuge        VARCHAR(120),
  SOLIMTelefone       VARCHAR(20),
  SOLIMEmail          VARCHAR(120),
  SOLIMEndereco       VARCHAR(200)
);

-- Andamentos do processo
CREATE TABLE SOLIA (
  SOLIACod                      INTEGER PRIMARY KEY,
  SOLICod                       INTEGER NOT NULL REFERENCES SOLI(SOLICod) ON DELETE CASCADE,
  SOLIAData                     DATETIME,       -- lancamento
  SOLIAProxContato              DATETIME,
  SOLIAFase                     VARCHAR(40),
  SOLIADesc                     VARCHAR(150),
  SOLIAResponsavel              VARCHAR(30),    -- Escritorio / Contratante / Cartorio / Cliente
  SOLIAGrupo                    VARCHAR(30),
  OPECod                        INTEGER REFERENCES OPE(OPECod),   -- lancado por
  SOLIAOPEAtribuido             INTEGER REFERENCES OPE(OPECod),   -- atribuido para
  SOLIADocumento                INTEGER DEFAULT 0,                -- 1 = documento gerado
  SOLIAComplemento              TEXT,
  SOLIAObsInterna               TEXT,
  SOLIACustaVinculada           VARCHAR(80),
  SOLIADataVencimentoAndamento  DATETIME,       -- BI: inicio/fim do prazo
  SOLIADataConclusaoAndamento   DATETIME
);

-- Custas lancadas no processo
CREATE TABLE RCOC (
  RCOCCod            INTEGER PRIMARY KEY,
  SOLICod            INTEGER NOT NULL REFERENCES SOLI(SOLICod) ON DELETE CASCADE,
  CUSCCod            INTEGER NOT NULL REFERENCES CUSC(CUSCCod),
  RCOCValor          NUMERIC(15,2) DEFAULT 0,
  RCOCVencimento     DATE,
  RCOCPago           INTEGER DEFAULT 0,
  RCOCDataPagamento  DATE
);

CREATE INDEX IX_SOLIM_SOLI ON SOLIM(SOLICod);
CREATE INDEX IX_SOLIA_SOLI ON SOLIA(SOLICod);
CREATE INDEX IX_RCOC_SOLI  ON RCOC(SOLICod);

-- ============================================================================
-- MODELOS DE GRID - mesmas tabelas e colunas do SGI.
--   SGIGridColuna          catalogo das colunas que a consulta sabe mostrar
--                          (modulo 2 = Consulta Geral). NomeCampoNoSQL e' o
--                          campo da vwConsultaGeral; Objeto diz como mostrar
--                          (TEXTO, INTEIRO, VALOR, DATA, SITUACAO, DIAS, LISTA).
--   SGIGridTemplate        os modelos ("Template Grid" da consulta)
--   SGIGridColunaTemplate  quais colunas entram em cada modelo, e em que ordem
--   SGIUsuGridLargura      largura que cada usuario gravou para cada coluna
-- O "Template padrao" nao e' gravado: sao todas as colunas do catalogo.
-- ID e Selecionar sao fixas (sempre as duas primeiras), como no SGI.
-- ============================================================================
CREATE TABLE SGIGridColuna (
  SGIGridColunaCod             INTEGER PRIMARY KEY,
  SGIGridColunaDesc            VARCHAR(80) NOT NULL,
  SGIGridColunaIndex           INTEGER NOT NULL,
  SGIGridColunaObjeto          VARCHAR(20) NOT NULL,
  SGIGridColunaNomeCampoNoSQL  VARCHAR(60),
  SGIGridColunaLargura         INTEGER DEFAULT 0,      -- 0 = pelo conteudo
  SGIGridColunaModulo          INTEGER DEFAULT 2,
  SGIGridColunaFixa            INTEGER DEFAULT 0,
  SGIValAndaCamposCod          INTEGER                -- preenchido quando a coluna e' um campo adicional
);

CREATE TABLE SGIGridTemplate (
  SGIGridTemplateCod     INTEGER PRIMARY KEY,
  SGIGridTemplateDesc    VARCHAR(80) NOT NULL,
  SGIGridTemplateAtivo   INTEGER DEFAULT 1,
  SGIGridTemplateModulo  INTEGER DEFAULT 2
);

CREATE TABLE SGIGridColunaTemplate (
  SGIGridTemplateCod          INTEGER NOT NULL,
  SGIGridColunaCod            INTEGER NOT NULL,
  SGIGridColunaTemplateIndex  INTEGER NOT NULL,
  SGIGridColunaTemplateAtivo  INTEGER DEFAULT 1,       -- 1 ativo, 99 retirado (como no SGI)
  PRIMARY KEY (SGIGridTemplateCod, SGIGridColunaCod)
);

CREATE TABLE SGIUsuGridLargura (
  OPECod            INTEGER NOT NULL,
  SGIGridColunaCod  INTEGER NOT NULL,
  Largura           INTEGER NOT NULL,
  DtAtualizacao     DATETIME DEFAULT (datetime('now','localtime')),
  PRIMARY KEY (OPECod, SGIGridColunaCod)
);

-- ============================================================================
-- CAMPOS ADICIONAIS - mesmo desenho dos campos Tipo 2/3/4 do SGI: o campo
-- novo nao vira coluna na SOLI, o valor vai para tabela.
--   SGIValAndaCampos       o campo: rotulo, tipo (2 lista, 3 data, 4 texto),
--                          obrigatorio, ativo (excluir = desativar)
--   SGIValAndaCamposOpcao  as opcoes da lista, com cor para a etiqueta
--   SGISOLIValAndaDado     o valor de cada processo (no SGI a chave e'
--                          SOLSCod; aqui, SOLICod)
-- ============================================================================
CREATE TABLE SGIValAndaCampos (
  SGIValAndaCamposCod          INTEGER PRIMARY KEY,
  SGIValAndaCamposLabel        VARCHAR(80) NOT NULL,
  SGIValAndaCamposTipo         INTEGER NOT NULL,     -- 2 lista, 3 data, 4 texto
  SGIValAndaCamposEscopo       INTEGER DEFAULT 1,    -- 1 = por processo
  SGIValAndaCamposObrigatorio  INTEGER DEFAULT 0,
  SGIValAndaCamposAtivo        INTEGER DEFAULT 1
);

CREATE TABLE SGIValAndaCamposOpcao (
  SGIValAndaCamposOpcaoCod    INTEGER PRIMARY KEY,
  SGIValAndaCamposCod         INTEGER NOT NULL,
  SGIValAndaCamposOpcaoDesc   VARCHAR(100) NOT NULL,
  SGIValAndaCamposOpcaoOrdem  INTEGER DEFAULT 0,
  SGIValAndaCamposOpcaoCor    VARCHAR(7),           -- '#RRGGBB'
  SGIValAndaCamposOpcaoAtivo  INTEGER DEFAULT 1
);

CREATE TABLE SGISOLIValAndaDado (
  SGISOLIValAndaDadoCod     INTEGER PRIMARY KEY,
  SOLICod                   INTEGER NOT NULL,
  SGIValAndaCamposCod       INTEGER NOT NULL,
  ValorData                 DATE,
  ValorTexto                VARCHAR(500),
  SGIValAndaCamposOpcaoCod  INTEGER,
  OPECod                    INTEGER NOT NULL,
  DtGravacao                DATETIME DEFAULT (datetime('now','localtime'))
);
CREATE UNIQUE INDEX UX_SGISOLIValAndaDado_PorProcesso ON SGISOLIValAndaDado(SOLICod, SGIValAndaCamposCod);
"""]

for r in MENSALISTAS:
    L.append(f"INSERT INTO CLI VALUES ({', '.join(q(v) for v in r)});")

# --- catalogo de colunas da consulta (SGIGridColuna, modulo 2) ---
CATALOGO = [  # descricao, objeto, campo na vwConsultaGeral
    ("Sub Produto", "TEXTO", "SubProduto"), ("Mensalista", "TEXTO", "Mensalista"),
    ("Credor", "TEXTO", "Credor"), ("Tarefa / Responsável", "TEXTO", "Responsavel"),
    ("Prioridade", "TEXTO", "Prioridade"), ("Situação", "SITUACAO", "Situacao"),
    ("Devedor", "TEXTO", "Devedor"), ("CPF/CNPJ", "TEXTO", "CPF"),
    ("Telefones", "TEXTO", "Telefones"), ("Contrato(s)", "TEXTO", "SOLIContrato"),
    ("Protocolo", "TEXTO", "SOLIProtocolo"), ("Endereço Imóvel", "TEXTO", "EnderecoImovel"),
    ("Cidade/UF", "TEXTO", "CidadeUF"), ("Matrícula", "TEXTO", "SOLIMatricula"),
    ("V. Declarado", "VALOR", "SOLIValorDeclarado"), ("V. Atraso", "VALOR", "SOLIValorAtraso"),
    ("Qtd dias em atraso", "INTEIRO", "SOLIDiasAtraso"), ("Dt do lançamento", "DATA", "SOLIDataLancamento"),
    ("Prazo", "DATA", "SOLIPrazo"), ("Fase", "TEXTO", "Fase"),
    ("Dias na base", "DIAS", "DiasNaBase"), ("Último andamento", "TEXTO", "UltimoAndamento"),
    ("Custas em aberto", "VALOR", "CustasEmAberto")]
for i, (desc, obj, campo) in enumerate(CATALOGO, start=1):
    L.append("INSERT INTO SGIGridColuna (SGIGridColunaCod, SGIGridColunaDesc, SGIGridColunaIndex, "
             "SGIGridColunaObjeto, SGIGridColunaNomeCampoNoSQL) VALUES (%d, %s, %d, %s, %s);"
             % (i, q(desc), i, q(obj), q(campo)))

# --- campos adicionais (SGIValAndaCampos) + opcoes com cor ---
CAMPOS_AD = [  # cod, rotulo, tipo, obrigatorio, opcoes [(desc, cor)]
    (1, "Origem da carteira", 2, 0, [("Carteira própria", "#3B82F6"), ("Cessão de crédito", "#A855F7"),
                                     ("Consórcio", "#F59E0B")]),
    (2, "Data da notificação", 3, 0, []),
    (3, "Observação da cobrança", 4, 0, []),
    (4, "Resultado do contato", 2, 0, [("Sem contato", "#6B7280"), ("Promessa de pagamento", "#22C55E"),
                                       ("Recusou acordo", "#EF4444"), ("Pediu boleto", "#0EA5E9")]),
]
OPCOES = {}
op_cod = 0
for cod, rot, tipo, obrig, ops in CAMPOS_AD:
    L.append("INSERT INTO SGIValAndaCampos (SGIValAndaCamposCod, SGIValAndaCamposLabel, SGIValAndaCamposTipo, "
             "SGIValAndaCamposObrigatorio) VALUES (%d, %s, %d, %d);" % (cod, q(rot), tipo, obrig))
    OPCOES[cod] = []
    for ordem, (desc, cor) in enumerate(ops, start=1):
        op_cod += 1
        OPCOES[cod].append(op_cod)
        L.append("INSERT INTO SGIValAndaCamposOpcao (SGIValAndaCamposOpcaoCod, SGIValAndaCamposCod, "
                 "SGIValAndaCamposOpcaoDesc, SGIValAndaCamposOpcaoOrdem, SGIValAndaCamposOpcaoCor) "
                 "VALUES (%d, %d, %s, %d, %s);" % (op_cod, cod, q(desc), ordem, q(cor)))
    obj = {2: "LISTA", 3: "DATA", 4: "TEXTO"}[tipo]
    L.append("INSERT INTO SGIGridColuna (SGIGridColunaCod, SGIGridColunaDesc, SGIGridColunaIndex, "
             "SGIGridColunaObjeto, SGIGridColunaNomeCampoNoSQL, SGIValAndaCamposCod) "
             "VALUES (%d, %s, %d, %s, %s, %d);" % (100 + cod, q(rot), 100 + cod, q(obj), q("CAMPO_%d" % cod), cod))

# --- modelos (SGIGridTemplate / SGIGridColunaTemplate) ---
MODELOS = [  # cod, descricao, colunas (SGIGridColunaCod na ordem)
    (1, "Compacto (principais campos)", [1, 2, 3, 4, 6, 7, 8, 10, 16, 20, 21]),
    (2, "Cobrança (com campos adicionais)", [2, 6, 7, 8, 9, 16, 17, 101, 104, 102, 103, 22]),
]
for cod, desc, cols in MODELOS:
    L.append("INSERT INTO SGIGridTemplate (SGIGridTemplateCod, SGIGridTemplateDesc) VALUES (%d, %s);" % (cod, q(desc)))
    for idx, col in enumerate(cols):
        L.append("INSERT INTO SGIGridColunaTemplate (SGIGridTemplateCod, SGIGridColunaCod, "
                 "SGIGridColunaTemplateIndex) VALUES (%d, %d, %d);" % (cod, col, idx))
for t, rows in (("IPRO", PRODUTOS), ("FASE", FASES), ("OPE", OPERADORES),
                ("CUSC", CUSTAS), ("CARTORIO", CARTORIOS)):
    for r in rows:
        L.append(f"INSERT INTO {t} VALUES ({', '.join(q(v) for v in r)});")

L.append("")
solim = solia = rcoc = 0
SOLI_COLS = ("SOLICod, CLICod, IPROCod, FaseCod, OPECod, CartorioCod, SOLICredor, SOLICredorCNPJ, "
             "SOLICredorEndereco, SOLIContrato, SOLIProtocolo, SOLIMatricula, SOLIRegistro, SOLISubtipoBem, "
             "SOLIClassifImovel, SOLICondominio, SOLIEndereco, SOLINumero, SOLIComplemento, SOLIBairro, "
             "SOLICidade, SOLIUF, SOLICEP, SOLIValorAvaliacao, SOLIValorDeclarado, SOLIValorAtraso, "
             "SOLIDiasAtraso, SOLIQtdParcelas, SOLIPrimeiroVencimento, SOLIDataContrato, SOLINumCliente, "
             "SOLITipoContrato, SOLIMelhorContato, SOLIDataCadastro, SOLIDataLancamento, SOLIPrazo, "
             "SOLIPrioridade, SOLIWEB, SOLISuspenso, SOLIStatus, SOLICancelamento, SOLISuspensaoTemporaria, "
             "SOLIDeleted, SOLIDataSituacao, SOLIOPESituacao, SOLIExigencia, SOLIObs")

for cod in range(1, QTD_PROCESSOS + 1):
    ci = random.randrange(len(MENSALISTAS))
    cli = MENSALISTAS[ci]
    cred = CREDORES[ci] if random.random() < 0.8 else random.choice(CREDORES)
    cid, uf = random.choice(CIDADES)
    lanc = -random.randint(20, 420)
    prazo = random.randint(-40, 60)
    if random.random() < 0.08:
        prazo = 0
    web = 1 if random.random() < 0.06 else 0
    susp = random.choice([1, 99]) if random.random() < 0.06 else 0
    status = 100 if random.random() < 0.10 else 0
    canc = 1 if random.random() < 0.08 else 0
    vdecl = round(random.uniform(80000, 950000), 2)
    datraso = random.randint(0, 400)
    vatraso = round(vdecl * random.uniform(0.01, 0.15), 2)
    fase = random.randint(1, 7)
    dsit = momento(-random.randint(1, 40), random.randint(28800, 64800)) if (canc or susp or status) else None
    L.append(f"INSERT INTO SOLI ({SOLI_COLS}) VALUES (" + ", ".join(q(v) for v in [
        cod, cli[0], random.randint(1, 5), fase, random.randint(2, 7), random.choice(CARTORIOS)[0],
        cred[0], cred[1], cred[2],
        "%010d" % random.randint(10000000, 999999999),
        "%06d" % random.randint(100000, 999999), "%03d" % random.randint(1, 99999),
        "R.%02d" % random.randint(1, 12),
        random.choice(["Lote", "Casa", "Apartamento", "Sala"]),
        random.choice(["Urbano", "Urbano", "Rural"]), 1 if random.random() < 0.3 else 0,
        random.choice(RUAS), str(random.randint(10, 2500)),
        random.choice(["", "", "CASA 2", "APTO 304", "BLOCO B"]),
        random.choice(BAIRROS), cid, uf,
        "%02d.%03d-%03d" % (random.randint(10, 99), random.randint(0, 999), random.randint(0, 999)),
        round(vdecl * random.uniform(1.1, 2.6), 2), vdecl, vatraso, datraso,
        random.choice([120, 180, 192, 240, 360]), dia(lanc - random.randint(200, 900)),
        dia(lanc - random.randint(900, 1500)), "%07d" % random.randint(1000000, 9999999),
        random.choice(["HABITACIONAL_PROPRIOS", "SFH", "SFI", "CONSORCIO"]),
        random.choice(["E-mail", "WhatsApp", "Telefone"]),
        momento(lanc, random.randint(28800, 64800)), dia(lanc), dia(prazo),
        random.choice(["Normal", "Normal", "Normal", "Alta", "Urgente"]),
        web, susp, status, canc, 0, 0, dsit, random.randint(2, 7) if dsit else None,
        random.choice(EXIGENCIAS), "Processo fictício gerado para o exemplo."]) + ");")

    # devedores: 1 mutuario + as vezes conjuge e fiador
    pessoas = [("Mutuario", nome(), random.choice("MF"))]
    civ = random.choice(EST_CIVIL)
    if civ in ("Casado(a)", "União estável") or random.random() < 0.2:
        pessoas.append(("Conjuge", nome(), "F" if pessoas[0][2] == "M" else "M"))
        civ = "Casado(a)"
    if random.random() < 0.15:
        pessoas.append(("Fiador", nome(), random.choice("MF")))
    end_dev = "%s, %d - %s - %s/%s" % (random.choice(RUAS), random.randint(1, 900),
                                       random.choice(BAIRROS), cid, uf)
    for qual, nm, sexo in pessoas:
        solim += 1
        conj = None
        if qual == "Mutuario" and len(pessoas) > 1 and pessoas[1][0] == "Conjuge":
            conj = pessoas[1][1]
        elif qual == "Conjuge":
            conj = pessoas[0][1]
        L.append("INSERT INTO SOLIM VALUES (" + ", ".join(q(v) for v in [
            solim, cod, "Física", nm, cpf(),
            "%07d SSP/%s" % (random.randint(1000000, 9999999), uf), sexo, qual,
            civ if qual != "Fiador" else random.choice(EST_CIVIL),
            random.choice(REGIMES) if civ == "Casado(a)" and qual != "Fiador" else None,
            random.choice(PROFISSOES), "Brasileira", conj, fone(),
            nm.split()[0].lower() + "." + nm.split()[-1].lower() + "@exemplo.example",   # .example: dominio reservado (RFC 2606)
            end_dev]) + ");")

    # andamentos: um trecho da linha do tempo conforme a fase; cancelado fecha
    # com a sequencia de cancelamento
    n = min(len(LINHA_DO_TEMPO), 3 + fase * 3 + random.randint(0, 2))
    passos = LINHA_DO_TEMPO[:n] + (CANCELAMENTO if canc else [])
    dias = sorted(random.sample(range(lanc, 1), min(len(passos), -lanc + 1)))
    while len(dias) < len(passos):
        dias.append(0)
    for i, (fase_a, desc, grupo, doc) in enumerate(passos):
        solia += 1
        d = dias[i]
        seg = random.randint(28800, 64800)
        espera = 0 if doc else random.choice([0, 1, 2, 3, 5, 7, 7, 10, 14])
        lancou = 1 if (desc.startswith("Cadastrado") or "prenotada" in desc or
                       ("Cancelamento solicitado" in desc)) else random.randint(2, 7)
        resp = random.choice(["ESCRITÓRIO", "ESCRITÓRIO", "Contratante", "Cartório", "Cliente"]) \
            if doc else ("Contratante" if grupo == "CANCELAMENTO" or "suspenso" in desc else "ESCRITÓRIO")
        L.append("INSERT INTO SOLIA VALUES (" + ", ".join(q(v) for v in [
            solia, cod, momento(d, seg),
            momento(d + espera, seg if espera == 0 else 86399),
            fase_a, desc, resp, grupo, lancou,
            None if (doc or lancou == 1) else random.randint(2, 7), doc,
            "Complemento fictício do andamento %d." % (i + 1),
            "Observação interna fictícia." if random.random() < 0.3 else None,
            "%.2f - %d: 1ª Fase" % (random.uniform(100, 900), random.randint(10, 99)) if random.random() < 0.05 else None,
            momento(d + espera, 86399) if espera else None,
            momento(min(d + espera, 0), 86399) if (espera and i < len(passos) - 1) else None]) + ");")

    # campos adicionais deste processo (~70% preenchidos)
    if random.random() < 0.7:
        for camp in (1, 2, 3, 4):
            if random.random() < 0.25:
                continue
            data = texto = opcao = None
            if camp in OPCOES and OPCOES[camp]:
                opcao = random.choice(OPCOES[camp])
            elif camp == 2:
                data = dia(-random.randint(1, 120))
            else:
                texto = random.choice(["Ligar depois das 14h.", "Prefere contato por e-mail.",
                                       "Aguardando retorno do jurídico.", "Negociação em andamento."])
            L.append("INSERT INTO SGISOLIValAndaDado (SOLICod, SGIValAndaCamposCod, ValorData, ValorTexto, "
                     "SGIValAndaCamposOpcaoCod, OPECod) VALUES (%d, %d, %s, %s, %s, %d);"
                     % (cod, camp, q(data), q(texto), q(opcao), random.randint(2, 7)))

    for _ in range(random.randint(0, 5)):
        rcoc += 1
        v = -random.randint(0, 120) + 20
        pago = 1 if v < 0 and random.random() < 0.7 else 0
        L.append("INSERT INTO RCOC VALUES (" + ", ".join(q(v2) for v2 in [
            rcoc, cod, random.randint(1, 8), round(random.uniform(35, 4800), 2),
            dia(v), pago, dia(v - random.randint(0, 3)) if pago else None]) + ");")

L.append("""
-- ============================================================================
-- vwConsultaGeral: o que a tela de consulta le. Mesma ideia da view do DBSGI:
-- uma linha por processo, com o devedor principal, telefones e o ultimo
-- andamento ja resolvidos em SQL - a tela so' pinta.
--   QtdDias    = dias ate o prazo (negativo = em atraso, 0 = vence hoje)
--   DiasNaBase = dias desde o lancamento
-- ============================================================================
CREATE VIEW vwConsultaGeral AS
SELECT
  s.SOLICod,
  ip.IPRODesc                                   AS SubProduto,
  c.CLINome                                     AS Mensalista,
  s.SOLICredor                                  AS Credor,
  o.OPENome                                     AS Responsavel,
  s.SOLIPrioridade                              AS Prioridade,
  (SELECT m.SOLIMNome FROM SOLIM m WHERE m.SOLICod = s.SOLICod
     ORDER BY CASE m.SOLIMQualificacao WHEN 'Mutuario' THEN 0 ELSE 1 END, m.SOLIMCod LIMIT 1) AS Devedor,
  (SELECT m.SOLIMCPF  FROM SOLIM m WHERE m.SOLICod = s.SOLICod
     ORDER BY CASE m.SOLIMQualificacao WHEN 'Mutuario' THEN 0 ELSE 1 END, m.SOLIMCod LIMIT 1) AS CPF,
  (SELECT group_concat(m.SOLIMTelefone, ' / ') FROM SOLIM m WHERE m.SOLICod = s.SOLICod) AS Telefones,
  (SELECT count(*) FROM SOLIM m WHERE m.SOLICod = s.SOLICod) AS QtdDevedores,
  s.SOLIContrato, s.SOLIProtocolo, s.SOLIMatricula,
  s.SOLIEndereco || ', ' || s.SOLINumero || ' - ' || s.SOLIBairro AS EnderecoImovel,
  s.SOLICidade || '/' || s.SOLIUF               AS CidadeUF,
  s.SOLIValorDeclarado, s.SOLIValorAtraso, s.SOLIDiasAtraso,
  s.SOLIDataLancamento, s.SOLIPrazo, s.SOLIDataCadastro,
  f.FaseDesc                                    AS Fase,
  CAST(julianday('now','localtime','start of day') - julianday(s.SOLIDataLancamento) AS INTEGER) AS DiasNaBase,
  CAST(julianday(s.SOLIPrazo) - julianday('now','localtime','start of day') AS INTEGER)          AS QtdDias,
  (SELECT a.SOLIADesc FROM SOLIA a WHERE a.SOLICod = s.SOLICod
     ORDER BY a.SOLIAData DESC, a.SOLIACod DESC LIMIT 1) AS UltimoAndamento,
  (SELECT round(ifnull(sum(r.RCOCValor),0),2) FROM RCOC r WHERE r.SOLICod = s.SOLICod AND r.RCOCPago = 0) AS CustasEmAberto,
  s.SOLIWEB, s.SOLISuspenso, s.SOLIStatus, s.SOLICancelamento,
  s.SOLISuspensaoTemporaria, s.SOLIDeleted,
  s.CLICod, s.IPROCod, s.FaseCod, s.OPECod
FROM SOLI s
JOIN CLI  c  ON c.CLICod  = s.CLICod
JOIN IPRO ip ON ip.IPROCod = s.IPROCod
JOIN FASE f  ON f.FaseCod = s.FaseCod
LEFT JOIN OPE o ON o.OPECod = s.OPECod;
""")

sql = "\n".join(L) + "\n"
with open(os.path.join(AQUI, "criar_banco.sql"), "w", encoding="utf-8", newline="\r\n") as fh:
    fh.write(sql)

db = os.path.join(AQUI, "DBSGI_Exemplo.db")
if os.path.exists(db):
    os.remove(db)
con = sqlite3.connect(db)
con.executescript(sql)
con.commit()
for t in ("CLI", "SOLI", "SOLIM", "SOLIA", "RCOC"):
    print(t, con.execute(f"select count(*) from {t}").fetchone()[0])
print("view", con.execute("select count(*) from vwConsultaGeral").fetchone()[0])
con.close()
