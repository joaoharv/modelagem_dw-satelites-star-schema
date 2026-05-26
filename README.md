<div align="center">

# 🛰️ DW Satélites Star Schema

### Data Warehouse dimensional para análise de satélites, operações orbitais e indicadores da indústria espacial

![Oracle](https://img.shields.io/badge/Oracle-SQL-red?style=for-the-badge&logo=oracle)
![Data Warehouse](https://img.shields.io/badge/Data%20Warehouse-Star%20Schema-blue?style=for-the-badge)
![Analytics](https://img.shields.io/badge/Analytics-BI%20%26%20Insights-purple?style=for-the-badge)
![Status](https://img.shields.io/badge/status-academic%20project-green?style=for-the-badge)

</div>

---

## 📌 Sobre o projeto

Este projeto apresenta a modelagem e implementação de um **Data Warehouse dimensional em Star Schema** para análise de dados da indústria espacial, com foco em satélites ativos, operadores, órbitas, missões, lançamentos e eventos operacionais.

A solução foi desenvolvida no contexto da disciplina de **Data Warehousing**, utilizando como base dados públicos da **UCS Satellite Database** e uma base operacional simulada de monitoramento de ciclos orbitais em 2026.

O objetivo principal é transformar datasets originalmente planos (*flat datasets*) em uma estrutura analítica escalável, organizada e preparada para consultas executivas, indicadores de desempenho e análises de negócio.

---

## 🎯 Objetivos

- Modelar um Data Warehouse no padrão **Star Schema**.
- Separar dados descritivos em dimensões analíticas.
- Centralizar métricas operacionais em uma tabela fato.
- Criar scripts SQL para construção do modelo físico em Oracle.
- Responder perguntas executivas sobre desempenho, consumo energético, alertas, usuários atendidos e eficiência operacional dos satélites.
- Gerar uma base pronta para uso em ferramentas de BI e dashboards.

---

## 🧠 Visão geral da arquitetura

```mermaid
erDiagram
    FATO_MONITORAMENTO_SATELITE }o--|| DIM_TEMPO : possui
    FATO_MONITORAMENTO_SATELITE }o--|| DIM_SATELITE : monitora
    FATO_MONITORAMENTO_SATELITE }o--|| DIM_OPERADOR : operado_por
    FATO_MONITORAMENTO_SATELITE }o--|| DIM_ORBITA : orbita_em
    FATO_MONITORAMENTO_SATELITE }o--|| DIM_MISSAO : finalidade
    FATO_MONITORAMENTO_SATELITE }o--|| DIM_LANCAMENTO : lancado_por
    FATO_MONITORAMENTO_SATELITE }o--|| DIM_FABRICANTE : fabricado_por
```

O modelo é composto por uma tabela fato central e sete dimensões principais.

### Tabela fato

| Tabela | Descrição |
|---|---|
| `FATO_MONITORAMENTO_SATELITE` | Armazena os eventos operacionais dos satélites, com métricas de transmissão, consumo, alertas, horas de operação e usuários atendidos. |

### Dimensões

| Dimensão | Descrição |
|---|---|
| `DIM_TEMPO` | Permite análises por data, hora, mês, trimestre, semestre, ano e década. |
| `DIM_SATELITE` | Contém dados oficiais do satélite, identificadores, data de lançamento, massa e vida útil esperada. |
| `DIM_OPERADOR` | Armazena informações sobre operador, país, registro na ONU e tipo de usuário. |
| `DIM_ORBITA` | Representa classe orbital, tipo de órbita, perigeu, apogeu, inclinação e período orbital. |
| `DIM_MISSAO` | Classifica a finalidade principal e detalhada da missão do satélite. |
| `DIM_LANCAMENTO` | Guarda base de lançamento, veículo lançador e país de lançamento. |
| `DIM_FABRICANTE` | Contém fabricante e país de fabricação. |

---

## 🗂️ Estrutura do repositório

```bash
DW_SATELITES_STARSHEMA/
│
├── Satelites_DW_StarSchema/       # Pasta principal do projeto
│
├── Cria.sql                       # Script de criação das tabelas, chaves e constraints
├── Apaga.sql                      # Script para remover objetos do banco
├── componentes.txt                # Integrantes do projeto
├── perguntas_executivas.txt       # Consultas analíticas e interpretações executivas
├── evidencia.jpeg                 # Evidência visual da execução/modelagem
├── Modelo_Fisico.pdf              # Modelo físico do Data Warehouse
├── Modelo_Logico.pdf              # Modelo lógico do Data Warehouse
├── Satelites_DW_StarSchema.dmd    # Arquivo do Oracle SQL Developer Data Modeler
└── README.md                      # Documentação do projeto
```

---

## 📊 Perguntas analíticas respondidas

O projeto foi estruturado para responder perguntas de negócio como:

1. Qual é o volume total de dados transmitidos por satélite?
2. Quais países operadores possuem maior quantidade de usuários atendidos em órbita?
3. Existe relação entre tipo de órbita e consumo médio de energia?
4. Quais operadores possuem maior quantidade de alertas operacionais?
5. Qual é a média de transmissões por finalidade de satélite?
6. Quais satélites apresentam maior eficiência operacional em GB/kWh?
7. Como evoluíram as horas de operação ao longo dos meses de 2026?
8. Existe relação entre vida útil esperada e alertas operacionais?

---

## 🔎 Principais insights encontrados

### 🛰️ Satélites com maior volume de dados

Satélites como **Anik F1R**, **AAt-4** e **Astra 1KR** aparecem entre os maiores volumes de dados transmitidos, indicando alta capacidade operacional em ciclos de comunicação.

### 🌎 Países com maior base atendida

Os **Estados Unidos** lideram em quantidade de usuários atendidos, seguidos por operadores multinacionais, China, Espanha e Canadá.

### ⚡ Eficiência operacional

A métrica **GB transmitidos por kWh consumido** permite identificar satélites com melhor aproveitamento energético. Satélites como **Amazonas-Nexus** e **Amazonia-1** se destacam como benchmarks de eficiência.

### 🚨 Alertas operacionais

Operadores com grande frota tendem a apresentar maior volume absoluto de alertas. Por isso, uma métrica mais justa seria avaliar **alertas por hora de operação**, evitando interpretações enviesadas por escala.

---

## 🧱 Modelo dimensional

A modelagem utiliza o padrão **Star Schema**, indicado para ambientes analíticos por oferecer:

- Melhor desempenho em consultas agregadas.
- Menor redundância em atributos descritivos.
- Facilidade para criação de dashboards.
- Separação clara entre fatos e dimensões.
- Escalabilidade para novas cargas de dados.

---

## 🛠️ Tecnologias e ferramentas

- **Oracle Database**
- **Oracle SQL Developer Data Modeler**
- **SQL**
- **Modelo dimensional**
- **Star Schema**
- **Data Warehousing**
- **UCS Satellite Database**
- **Análise executiva de indicadores**

---

## 🚀 Como executar

### 1. Clone o repositório

```bash
git clone https://github.com/seu-usuario/nome-do-repositorio.git
cd nome-do-repositorio
```

### 2. Execute o script de criação

No Oracle SQL Developer ou ambiente Oracle equivalente:

```sql
@Cria.sql
```

### 3. Consulte o modelo

Abra o arquivo `.dmd` no **Oracle SQL Developer Data Modeler** para visualizar ou editar o modelo dimensional.

### 4. Rode as consultas executivas

Utilize o arquivo `perguntas_executivas.txt` como referência para as análises de negócio e interpretação dos resultados.

### 5. Remova os objetos, se necessário

```sql
@Apaga.sql
```

---

## 📈 Métricas disponíveis

A tabela fato permite analisar:

| Métrica | Descrição |
|---|---|
| `QTDE_DADOS_TRANSMITIDOS_GB` | Volume de dados transmitidos em GB. |
| `QTDE_CONSUMO_ENERGIA_KWH` | Consumo de energia durante o ciclo operacional. |
| `QTDE_TRANSMISSOES` | Quantidade de transmissões realizadas. |
| `QTDE_ALERTAS` | Número de alertas operacionais registrados. |
| `QTDE_HORAS_OPERACAO` | Horas de operação ativa. |
| `QTDE_USUARIOS_ATENDIDOS` | Usuários, dispositivos ou pontos atendidos. |

---

## 💡 Possíveis evoluções

- Criar dashboards em Power BI, Tableau ou Looker Studio.
- Automatizar processo de ETL/ELT.
- Criar views analíticas para indicadores executivos.
- Adicionar métricas de custo operacional.
- Calcular alertas por hora de operação.
- Incluir séries históricas reais de novos períodos.
- Criar camada semântica para consumo por BI.
- Transformar o projeto em pipeline completo de dados.

---

## 🧑‍💻 Autor

Projeto acadêmico desenvolvido para a disciplina de **Data Warehousing**, com foco em modelagem dimensional aplicada à indústria espacial.

---

<div align="center">

### ⭐ Se este projeto te ajudou, considere deixar uma estrela no repositório.

**Data Warehouse • Satélites • Star Schema • Oracle • Analytics**

</div>
