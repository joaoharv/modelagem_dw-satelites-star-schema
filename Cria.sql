-- Cria.sql
-- Modelo Logico - Monitoramento de Satelites
-- Revisado para Oracle Database 11g
-- Ajustes realizados:
-- 1) Separacao entre script de criacao e script de exclusao.
-- 2) Correcao dos nomes de constraints para respeitar o limite de 30 caracteres do Oracle 11g.
-- 3) Criacao das dimensoes antes da tabela fato.
-- 4) Criacao das FKs apos todas as tabelas existirem.

CREATE TABLE DIM_FABRICANTE
(
    SK_FABRICANTE      NUMBER(10)    NOT NULL,
    NM_FABRICANTE      VARCHAR2(200) NOT NULL,
    NM_PAIS_FABRICANTE VARCHAR2(100) NOT NULL
);

COMMENT ON COLUMN DIM_FABRICANTE.SK_FABRICANTE IS 'Surrogate Key - chave primaria da dimensao fabricante. Gerada por sequence Oracle.';
COMMENT ON COLUMN DIM_FABRICANTE.NM_FABRICANTE IS 'Nome do fabricante/contratado do satelite (campo ''Contractor'').';
COMMENT ON COLUMN DIM_FABRICANTE.NM_PAIS_FABRICANTE IS 'Pais de origem do fabricante (campo ''Country of Contractor''). Suporta analise industrial.';

ALTER TABLE DIM_FABRICANTE
    ADD CONSTRAINT DIM_FABRICANTE_PK PRIMARY KEY (SK_FABRICANTE);


CREATE TABLE DIM_LANCAMENTO
(
    SK_LANCAMENTO       NUMBER(10)    NOT NULL,
    NM_BASE_LANCAMENTO  VARCHAR2(200) NOT NULL,
    NM_VEICULO_LANCADOR VARCHAR2(100),
    NM_PAIS_LANCAMENTO  VARCHAR2(100) NOT NULL
);

COMMENT ON COLUMN DIM_LANCAMENTO.SK_LANCAMENTO IS 'Surrogate Key - chave primaria da dimensao lancamento. Gerada por sequence Oracle.';
COMMENT ON COLUMN DIM_LANCAMENTO.NM_BASE_LANCAMENTO IS 'Nome do local de lancamento (campo ''Launch Site''). Ex: Cape Canaveral, Baikonur.';
COMMENT ON COLUMN DIM_LANCAMENTO.NM_VEICULO_LANCADOR IS 'Veiculo lancador utilizado (campo ''Launch Vehicle''). Ex: Falcon 9, Ariane 5, PSLV.';
COMMENT ON COLUMN DIM_LANCAMENTO.NM_PAIS_LANCAMENTO IS 'Pais de origem do veiculo lancador (derivado do Launch Site). Suporta analise geopolitica.';

ALTER TABLE DIM_LANCAMENTO
    ADD CONSTRAINT DIM_LANCAMENTO_PK PRIMARY KEY (SK_LANCAMENTO);


CREATE TABLE DIM_MISSAO
(
    SK_MISSAO               NUMBER(10)    NOT NULL,
    DS_FINALIDADE_PRINCIPAL VARCHAR2(100) NOT NULL,
    DS_FINALIDADE_DETALHADA VARCHAR2(255)
);

COMMENT ON COLUMN DIM_MISSAO.SK_MISSAO IS 'Surrogate Key - chave primaria da dimensao missao. Gerada por sequence Oracle.';
COMMENT ON COLUMN DIM_MISSAO.DS_FINALIDADE_PRINCIPAL IS 'Finalidade principal do satelite (campo ''Purpose''): Communications, Earth Observation, etc.';
COMMENT ON COLUMN DIM_MISSAO.DS_FINALIDADE_DETALHADA IS 'Finalidade detalhada (campo ''Detailed Purpose''): ex: Infrared Imaging, AIS, etc.';

ALTER TABLE DIM_MISSAO
    ADD CONSTRAINT DIM_MISSAO_PK PRIMARY KEY (SK_MISSAO);


CREATE TABLE DIM_OPERADOR
(
    SK_OPERADOR          NUMBER(10)    NOT NULL,
    NM_OPERADOR          VARCHAR2(200) NOT NULL,
    NM_PAIS_OPERADOR     VARCHAR2(100),
    NM_PAIS_REGISTRO_ONU VARCHAR2(100),
    TP_USUARIO           VARCHAR2(50)
);

COMMENT ON COLUMN DIM_OPERADOR.SK_OPERADOR IS 'Surrogate Key - chave primaria da dimensao operador. Gerada por sequence Oracle.';
COMMENT ON COLUMN DIM_OPERADOR.NM_OPERADOR IS 'Nome do operador/proprietario do satelite (campo ''Operator/Owner'').';
COMMENT ON COLUMN DIM_OPERADOR.NM_PAIS_OPERADOR IS 'Pais do operador (campo ''Country of Operator/Owner''). Suporta analise geopolitica.';
COMMENT ON COLUMN DIM_OPERADOR.NM_PAIS_REGISTRO_ONU IS 'Pais/organizacao de registro na ONU (campo ''Country/Org of UN Registry'').';
COMMENT ON COLUMN DIM_OPERADOR.TP_USUARIO IS 'Tipo de usuario: Commercial, Military, Government, Civil. Permite segmentacao por setor.';

ALTER TABLE DIM_OPERADOR
    ADD CONSTRAINT DIM_OPERADOR_PK PRIMARY KEY (SK_OPERADOR);


CREATE TABLE DIM_ORBITA
(
    SK_ORBITA              NUMBER(10)    NOT NULL,
    DS_CLASSE_ORBITA       VARCHAR2(50)  NOT NULL,
    DS_TIPO_ORBITA         VARCHAR2(100),
    QT_PERIGEU_KM          NUMBER(10,2),
    QT_APOGEU_KM           NUMBER(10,2),
    QT_INCLINACAO_GRAUS    NUMBER(7,4),
    QT_PERIODO_ORBITAL_MIN NUMBER(10,4)  NOT NULL
);

COMMENT ON COLUMN DIM_ORBITA.SK_ORBITA IS 'Surrogate Key - chave primaria da dimensao orbita. Gerada por sequence Oracle.';
COMMENT ON COLUMN DIM_ORBITA.DS_CLASSE_ORBITA IS 'Classe da orbita: LEO, MEO, GEO, HEO, etc. Principal agrupador analitico orbital.';
COMMENT ON COLUMN DIM_ORBITA.DS_TIPO_ORBITA IS 'Tipo de orbita: Sun-Synchronous, Polar, Equatorial, etc. Detalha o perfil orbital.';
COMMENT ON COLUMN DIM_ORBITA.QT_PERIGEU_KM IS 'Altitude no ponto mais baixo da orbita (km). Suporta analise de cobertura orbital.';
COMMENT ON COLUMN DIM_ORBITA.QT_APOGEU_KM IS 'Altitude no ponto mais alto da orbita (km). Suporta analise de cobertura orbital.';
COMMENT ON COLUMN DIM_ORBITA.QT_INCLINACAO_GRAUS IS 'Inclinacao orbital em graus. Indica a area geografica coberta pelo satelite.';
COMMENT ON COLUMN DIM_ORBITA.QT_PERIODO_ORBITAL_MIN IS 'Periodo orbital em minutos. Indica quantas vezes o satelite orbita a Terra por dia.';

ALTER TABLE DIM_ORBITA
    ADD CONSTRAINT DIM_ORBITA_PK PRIMARY KEY (SK_ORBITA);


CREATE TABLE DIM_SATELITE
(
    SK_SATELITE                NUMBER(10)    NOT NULL,
    NM_OFICIAL_SATELITE        VARCHAR2(200) NOT NULL,
    NM_ALTERNATIVO_SATELITE    VARCHAR2(300),
    CD_COSPAR                  VARCHAR2(20),
    CD_NORAD                   NUMBER(10),
    DT_LANCAMENTO              DATE          NOT NULL,
    QT_MASSA_LANCAMENTO_KG     NUMBER(10,2),
    QT_VIDA_UTIL_ESPERADA_ANOS NUMBER(5,1)
);

COMMENT ON COLUMN DIM_SATELITE.SK_SATELITE IS 'Surrogate Key - chave primaria da dimensao satelite. Gerada por sequence Oracle.';
COMMENT ON COLUMN DIM_SATELITE.NM_OFICIAL_SATELITE IS 'Nome oficial atual do satelite. Chave de negocio de ligacao com a tabela de monitoramento.';
COMMENT ON COLUMN DIM_SATELITE.NM_ALTERNATIVO_SATELITE IS 'Nomes alternativos historicos do satelite (campo ''Name of Satellite, Alternate Names'').';
COMMENT ON COLUMN DIM_SATELITE.CD_COSPAR IS 'Codigo COSPAR (ex: 2019-089H). Chave natural de negocio - nao usada como PK.';
COMMENT ON COLUMN DIM_SATELITE.CD_NORAD IS 'Numero NORAD (ex: 44859). Chave natural de negocio - nao usada como PK.';
COMMENT ON COLUMN DIM_SATELITE.DT_LANCAMENTO IS 'Data de lancamento do satelite. Permite analises de antiguidade e ciclo de vida.';
COMMENT ON COLUMN DIM_SATELITE.QT_MASSA_LANCAMENTO_KG IS 'Massa de lancamento em kg. Util para segmentar satelites por porte.';
COMMENT ON COLUMN DIM_SATELITE.QT_VIDA_UTIL_ESPERADA_ANOS IS 'Vida util esperada em anos. Permite cruzar performance operacional x tempo de vida planejado.';

ALTER TABLE DIM_SATELITE
    ADD CONSTRAINT DIM_SATELITE_PK PRIMARY KEY (SK_SATELITE);


CREATE TABLE DIM_TEMPO
(
    SK_TEMPO     NUMBER(10)   NOT NULL,
    DT_EVENTO    DATE         NOT NULL,
    HR_EVENTO    NUMBER(4,2)  NOT NULL,
    NR_DIA       NUMBER(2),
    NR_MES       NUMBER(2),
    NM_MES       VARCHAR2(20),
    NR_TRIMESTRE NUMBER(1),
    NR_SEMESTRE  NUMBER(1),
    NR_ANO       NUMBER(4),
    NR_DECADA    NUMBER(4)
);

COMMENT ON COLUMN DIM_TEMPO.SK_TEMPO IS 'Surrogate Key - chave primaria da dimensao tempo. Gerada por sequence Oracle.';
COMMENT ON COLUMN DIM_TEMPO.DT_EVENTO IS 'Data completa do evento operacional, sem componente de hora. Usada para drill-down diario.';
COMMENT ON COLUMN DIM_TEMPO.HR_EVENTO IS 'Hora do evento, de 0 a 23.99. Permite analise de janelas horarias de operacao.';
COMMENT ON COLUMN DIM_TEMPO.NR_DIA IS 'Numero do dia no mes, de 1 a 31. Suporta segmentacao diaria.';
COMMENT ON COLUMN DIM_TEMPO.NR_MES IS 'Numero do mes, de 1 a 12. Suporta agrupamento mensal.';
COMMENT ON COLUMN DIM_TEMPO.NM_MES IS 'Nome do mes em portugues. Usado em relatorios e dashboards.';
COMMENT ON COLUMN DIM_TEMPO.NR_TRIMESTRE IS 'Trimestre do ano, de 1 a 4. Suporta analise trimestral.';
COMMENT ON COLUMN DIM_TEMPO.NR_SEMESTRE IS 'Semestre do ano, de 1 a 2. Suporta analise semestral.';
COMMENT ON COLUMN DIM_TEMPO.NR_ANO IS 'Ano do evento. Suporta analise anual e de tendencia.';
COMMENT ON COLUMN DIM_TEMPO.NR_DECADA IS 'Decada do evento. Suporta analise de longo prazo.';

ALTER TABLE DIM_TEMPO
    ADD CONSTRAINT DIM_TEMPO_PK PRIMARY KEY (SK_TEMPO);


CREATE TABLE FATO_MONITORAMENTO_SATELITE
(
    SK_FATO_MONITORAMENTO      NUMBER(10) NOT NULL,
    SK_TEMPO                   NUMBER(10) NOT NULL,
    SK_SATELITE                NUMBER(10) NOT NULL,
    SK_OPERADOR                NUMBER(10) NOT NULL,
    SK_ORBITA                  NUMBER(10) NOT NULL,
    SK_MISSAO                  NUMBER(10) NOT NULL,
    SK_LANCAMENTO              NUMBER(10) NOT NULL,
    SK_FABRICANTE              NUMBER(10) NOT NULL,
    QTDE_DADOS_TRANSMITIDOS_GB NUMBER(18,2),
    QTDE_CONSUMO_ENERGIA_KWH   NUMBER(18,2),
    QTDE_TRANSMISSOES          NUMBER(18),
    QTDE_ALERTAS               NUMBER(18),
    QTDE_HORAS_OPERACAO        NUMBER(18,2),
    QTDE_USUARIOS_ATENDIDOS    NUMBER(18)
);

COMMENT ON COLUMN FATO_MONITORAMENTO_SATELITE.SK_FATO_MONITORAMENTO IS 'Surrogate Key - chave primaria sintetica da tabela fato. Gerada por sequence Oracle.';
COMMENT ON COLUMN FATO_MONITORAMENTO_SATELITE.QTDE_DADOS_TRANSMITIDOS_GB IS 'Metrica: volume de dados transmitidos no evento em GB. Regra: SUM, AVG.';
COMMENT ON COLUMN FATO_MONITORAMENTO_SATELITE.QTDE_CONSUMO_ENERGIA_KWH IS 'Metrica: consumo de energia no evento em KWh. Regra: SUM, AVG.';
COMMENT ON COLUMN FATO_MONITORAMENTO_SATELITE.QTDE_TRANSMISSOES IS 'Metrica: numero de transmissoes realizadas no evento. Regra: SUM.';
COMMENT ON COLUMN FATO_MONITORAMENTO_SATELITE.QTDE_ALERTAS IS 'Metrica: numero de alertas operacionais gerados no evento. Regra: SUM.';
COMMENT ON COLUMN FATO_MONITORAMENTO_SATELITE.QTDE_HORAS_OPERACAO IS 'Metrica: horas de operacao no evento. Regra: SUM, AVG.';
COMMENT ON COLUMN FATO_MONITORAMENTO_SATELITE.QTDE_USUARIOS_ATENDIDOS IS 'Metrica: usuarios atendidos no evento. Regra: SUM, AVG, MAX.';

ALTER TABLE FATO_MONITORAMENTO_SATELITE
    ADD CONSTRAINT FATO_MON_SAT_PK PRIMARY KEY (SK_FATO_MONITORAMENTO);

ALTER TABLE FATO_MONITORAMENTO_SATELITE
    ADD CONSTRAINT FMS_DIM_FABRICANTE_FK FOREIGN KEY (SK_FABRICANTE)
    REFERENCES DIM_FABRICANTE (SK_FABRICANTE);

ALTER TABLE FATO_MONITORAMENTO_SATELITE
    ADD CONSTRAINT FMS_DIM_LANCAMENTO_FK FOREIGN KEY (SK_LANCAMENTO)
    REFERENCES DIM_LANCAMENTO (SK_LANCAMENTO);

ALTER TABLE FATO_MONITORAMENTO_SATELITE
    ADD CONSTRAINT FMS_DIM_MISSAO_FK FOREIGN KEY (SK_MISSAO)
    REFERENCES DIM_MISSAO (SK_MISSAO);

ALTER TABLE FATO_MONITORAMENTO_SATELITE
    ADD CONSTRAINT FMS_DIM_OPERADOR_FK FOREIGN KEY (SK_OPERADOR)
    REFERENCES DIM_OPERADOR (SK_OPERADOR);

ALTER TABLE FATO_MONITORAMENTO_SATELITE
    ADD CONSTRAINT FMS_DIM_ORBITA_FK FOREIGN KEY (SK_ORBITA)
    REFERENCES DIM_ORBITA (SK_ORBITA);

ALTER TABLE FATO_MONITORAMENTO_SATELITE
    ADD CONSTRAINT FMS_DIM_SATELITE_FK FOREIGN KEY (SK_SATELITE)
    REFERENCES DIM_SATELITE (SK_SATELITE);

ALTER TABLE FATO_MONITORAMENTO_SATELITE
    ADD CONSTRAINT FMS_DIM_TEMPO_FK FOREIGN KEY (SK_TEMPO)
    REFERENCES DIM_TEMPO (SK_TEMPO);
