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
        "LOTE 14A, AGUA QUENTE, ZONA RURAL"]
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
               (6, "BMXTESTE", "66.666.666/0001-66")]
CREDORES = [  # nome, CNPJ, endereco
    ("ADMINISTRADORA AURORA DE CONSORCIOS S.A", "16.551.061/0001-87", "SIG QUADRA 01, LOTE 985, SALA 302, BRASILIA/DF"),
    ("BANCO HORIZONTE S.A", "60.111.222/0001-12", "AVENIDA PAULISTA, 1000, SAO PAULO/SP"),
    ("VALE VERDE ADMINISTRADORA DE CONSORCIOS LTDA", "07.653.228/0001-20", "RUA DAS FLORES, 210, GOIANIA/GO"),
    ("COOPERATIVA DE CREDITO MONTE AZUL", "11.104.828/0001-06", "AVENIDA AFONSO PENA, 455, BELO HORIZONTE/MG"),
    ("COMPANHIA IMOBILIARIA PLANALTO", "00.359.877/0001-73", "SETOR COMERCIAL SUL, QUADRA 6, BRASILIA/DF"),
    ("FINANCEIRA BMX S.A", "99.888.777/0001-66", "RUA DO TESTE, 1, CURITIBA/PR")]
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
              "Emolumentos complementares. Vai passar os dados bancários assim que receber a notificação.",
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


def cpf():
    d = [random.randint(0, 9) for _ in range(11)]
    return "%d%d%d.%d%d%d.%d%d%d-%d%d" % tuple(d)


def fone():
    return "(%02d) 9%04d-%04d" % (random.choice([61, 62, 31, 11, 41, 63]),
                                  random.randint(1000, 9999), random.randint(1000, 9999))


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
"""]

for r in MENSALISTAS:
    L.append(f"INSERT INTO CLI VALUES ({', '.join(q(v) for v in r)});")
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
            nm.split()[0].lower() + "." + nm.split()[-1].lower() + "@exemplo.com.br",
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
