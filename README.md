# 🎓 Sistema de Business Intelligence para Gestão Acadêmica - IFCE

<p align="center">

![Power BI](https://img.shields.io/badge/Power_BI-F2C811?logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-005C99)
![Power Query](https://img.shields.io/badge/Power_Query-217346)
![Excel](https://img.shields.io/badge/Microsoft_Excel-217346?logo=microsoftexcel&logoColor=white)
![ETL](https://img.shields.io/badge/ETL-4B0082)
![Star Schema](https://img.shields.io/badge/Star_Schema-0A66C2)
![Business Intelligence](https://img.shields.io/badge/Business_Intelligence-1F4E79)

</p>

> **Trabalho de Conclusão de Curso** que cobre as quatro camadas de uma solução de BI - **entrada de dados**, **ETL**, **modelo dimensional** e **UX/UI** - aplicadas a um problema real do **Instituto Federal do Ceará (IFCE)**: acompanhar evasão e conclusão de **133 mil matrículas** em **33 campi**. Resultado: **71 medidas DAX** e um dashboard de 24 páginas, com identidade visual própria desenhada no **PowerPoint**, publicado e navegável por qualquer gestor sem treinamento em BI.

<p align="center">
  <a href="https://app.powerbi.com/view?r=eyJrIjoiNjNkY2MwNjMtOGNiZi00NmRjLWFlN2YtOGVlMjYxNjgyNGIxIiwidCI6IjI0YjcyZmM0LWNhZWMtNDllMi1iMGE3LTcyNjY3NTQxYWE5MyJ9">
    <img src="https://img.shields.io/badge/▶️_Ver_Dashboard_ao_Vivo-F2C811?style=for-the-badge&logo=powerbi&logoColor=black" alt="Dashboard ao vivo">
  </a>
  <a href="https://www.linkedin.com/in/jessicalimaxlsx">
    <img src="https://img.shields.io/badge/LinkedIn-@jessicalimaxlsx-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white" alt="LinkedIn">
  </a>
</p>

---

## 🧭 Sumário

0. [Entenda o Projeto em 5 Minutos](#0-entenda-o-projeto-em-5-minutos)
1. [Visão Geral](#-1-visão-geral)
2. [Contexto do Projeto](#-2-contexto-do-projeto)
3. [Arquitetura da Solução](#-3-arquitetura-da-solução)
4. [Estatísticas do Projeto](#-4-estatísticas-do-projeto)
5. [Glossário de Negócio](#-5-glossário-de-negócio)
6. [Entrada de Dados](#-6-entrada-de-dados)
7. [Dicionário de Dados Completo](#-7-dicionário-de-dados-completo)
8. [Pipeline de ETL](#-8-pipeline-de-etl--e-por-que-cada-escolha-foi-feita)
9. [Modelagem Dimensional e Modularidade](#-9-modelagem-dimensional-e-modularidade)
10. [Camada DAX](#-10-camada-dax)
11. [Design e UX/UI](#-11-design-e-uxui)
12. [Dashboard: Páginas e Navegação](#-12-dashboard--páginas-e-navegação)
13. [Boas Práticas e Habilidades Demonstradas](#-13-boas-práticas-e-habilidades-demonstradas)
14. [Limitações e Premissas Conhecidas](#-14-limitações-e-premissas-conhecidas)
15. [Segurança e Governança de Dados](#-15-segurança-e-governança-de-dados)
16. [Estrutura do Repositório](#-16-estrutura-do-repositório)
17. [Como Reproduzir o Projeto](#-17-como-reproduzir-o-projeto)
18. [Roadmap / Melhorias Futuras](#-18-roadmap--melhorias-futuras)
19. [Licença e Contato](#-19-licença-e-contato)

---

## 0) Entenda o Projeto em 5 Minutos

### Problema → Solução → Resultado

**Problema:** o IFCE tem 33 campi e mais de uma década de dados de matrícula, mas nenhuma forma centralizada de acompanhar ingresso, evasão e conclusão — nem de enxergar como isso varia por gênero, o que é exigido pelos objetivos institucionais do NUGEDS e do PDI.

**Solução:** um pipeline completo de BI construído sozinho(a), da ponta a ponta — ETL em Power Query sobre uma planilha institucional de 133 mil registros, modelo dimensional em Star Schema, 71 medidas DAX para padronizar as regras de negócio (o que conta como "evasão", "concluinte" etc.) e um dashboard de 24 páginas com identidade visual própria, publicado e navegável por qualquer gestor sem treinamento em BI.

**Resultado:** o dashboard revelou, por exemplo, que mulheres são apenas 26 a cada 100 concluintes homens nos cursos de Computação e TIC do IFCE, apesar de serem maioria entre os ingressantes do ensino superior no geral. Esse tipo de recorte, antes invisível na base bruta, hoje está disponível para embasar as políticas de permanência e equidade de gênero previstas no plano institucional do Instituto.

### Como navegar este README

| Se você tem... | Leia... |
|---|---|
| **5 minutos** | [Visão Geral](#-1-visão-geral) → [Contexto do Projeto](#-2-contexto-do-projeto) → [Arquitetura da Solução](#-3-arquitetura-da-solução) → [Boas Práticas e Habilidades Demonstradas](#-13-boas-práticas-e-habilidades-demonstradas) |
| **15+ minutos, quer o aprofundamento técnico** | [Estatísticas do Projeto](#-4-estatísticas-do-projeto) · [Glossário de Negócio](#-5-glossário-de-negócio) · [Entrada de Dados](#-6-entrada-de-dados) · [Dicionário de Dados](#-7-dicionário-de-dados-completo) · [Pipeline de ETL](#-8-pipeline-de-etl--e-por-que-cada-escolha-foi-feita) · [Modelagem Dimensional](#-9-modelagem-dimensional-e-modularidade) · [Camada DAX](#-10-camada-dax) · [Design e UX/UI](#-11-design-e-uxui) · [Dashboard: Páginas e Navegação](#-12-dashboard--páginas-e-navegação) |
| **Interesse em governança e maturidade do projeto** | [Limitações e Premissas Conhecidas](#-14-limitações-e-premissas-conhecidas) · [Segurança e Governança de Dados](#-15-segurança-e-governança-de-dados) |
| **Quer reproduzir ou explorar o código** | [Estrutura do Repositório](#-16-estrutura-do-repositório) · [Como Reproduzir o Projeto](#-17-como-reproduzir-o-projeto) · [Roadmap](#-18-roadmap--melhorias-futuras) |

---

## 🧩 1) Visão Geral

Este projeto nasceu como Trabalho de Conclusão de Curso e se tornou um estudo de caso completo de Business Intelligence aplicado a um problema institucional real: como o IFCE, com 33 campi e mais de uma década de série histórica, pode acompanhar ingresso, permanência e evasão de forma centralizada, confiável e visualmente acessível para gestores que não são especialistas em dados?

A resposta construída aqui cobre as quatro camadas de qualquer solução de BI madura:

| Camada | O que faz | Onde está documentado |
|---|---|---|
| **Entrada de Dados** | Recebe a planilha institucional da PROEN | Seção 6 |
| **ETL (Power Query)** | Limpa, tipa, valida e enriquece os dados brutos | Seção 8 |
| **Modelo Dimensional (DAX)** | Organiza os dados em Star Schema e calcula as regras de negócio | Seções 9 e 10 |
| **Apresentação (Design/UX)** | Traduz os números em uma experiência visual navegável | Seção 11 |

Cada decisão de arquitetura, por que Star Schema, por que uma tabela de medidas separada, por que os ícones de navegação foram desenhados no PowerPoint em vez de usados prontos, está documentada com o seu porquê ao longo deste README, não apenas o "o quê".

### ⚙️ Stack Tecnológica

| Camada | Tecnologia | Papel |
|---------|------------|---|
| Fonte de Dados | Microsoft Excel (.xlsx) | Entrada de dados administrativos da PROEN |
| ETL | Power Query (linguagem M) | Extração, limpeza, tipagem, validação |
| Modelagem | Star Schema | Organização dimensional do modelo |
| Camada Semântica | DAX | Regras de negócio e KPIs |
| Design de Interface | Microsoft PowerPoint | Criação de ícones, botões de navegação e identidade visual |
| Visualização | Power BI Desktop / Service | Renderização do dashboard e publicação |

### 🎯 Objetivos

- Consolidar indicadores acadêmicos de 33 campi em um ambiente analítico único;
- Automatizar o processo de preparação e validação dos dados, reduzindo trabalho manual da equipe da PROEN;
- Padronizar regras de negócio (ingresso, matrícula, egresso) por meio de medidas DAX auditáveis;
- Construir uma experiência visual que qualquer gestor entenda sem treinamento prévio em BI;
- Apoiar a tomada de decisão institucional com dashboards interativos, navegáveis e esteticamente consistentes.

---

## 🏫 2) Contexto do Projeto

A escolha do tema partiu de um problema real da PROEN/IFCE: a instituição possuía os dados de matrícula de seus 33 campi, mas não uma forma centralizada de acompanhar evasão e conclusão ao longo do tempo.

O projeto foi conduzido de forma solo, cobrindo todas as etapas: levantamento de requisitos com a base de dados fornecida pela PROEN, tradução das regras de negócio institucionais em lógica DAX (as definições de "evasão", "concluinte" e demais situações de matrícula seguem o Plano Estratégico para Permanência e Êxito dos Estudantes do IFCE, garantindo que o modelo reflita exatamente os critérios oficiais da instituição, não uma interpretação própria), modelagem, desenvolvimento das 71 medidas DAX e design da interface.

---

## 🏗️ 3) Arquitetura da Solução

```text
┌───────────────────────────┐
│  1. ENTRADA DE DADOS      │
│  PROEN / IFCE             │
│  Planilha Excel (.xlsx)   │
└────────────┬──────────────┘
             │
             ▼
┌───────────────────────────┐
│  2. ETL — Power Query (M) │
│  Import → Tipagem →       │
│  Limpeza → Enriquecimento │
│  → Validação → Dimensões  │
└────────────┬──────────────┘
             │
             ▼
┌───────────────────────────┐
│  3. MODELO DIMENSIONAL    │
│  Star Schema              │
│  fFato +        │
│  dCalendario + dCampus    │
└────────────┬──────────────┘
             │
             ▼
┌────────────────────────────┐
│  4. CAMADA DAX             │
│  71 medidas organizadas    │
│  em Medidas_Organizadas    │
└────────────┬───────────────┘
             │
             ▼
┌────────────────────────────┐
│  5. DESIGN / UX-UI         │
│  Ícones e navegação        │
│  desenhados no PowerPoint  │
└────────────┬───────────────┘
             │
             ▼
┌───────────────────────────┐
│  6. DASHBOARD PUBLICADO   │
│  24 páginas · Power BI    │
│  Service (link público)   │
└───────────────────────────┘
```

Cada camada tem responsabilidade única e é substituível sem afetar as demais, por exemplo, a camada de Design poderia ser trocada por outro conjunto de ícones sem alterar uma única medida DAX, e o modelo dimensional poderia trocar de fonte (Excel → banco relacional) sem alterar a camada de apresentação. Essa separação é o princípio central de **modularidade** aplicado neste projeto (detalhado na seção 9).

---

## 📈 4) Estatísticas do Projeto

| Indicador | Quantidade |
|-----------|-----------:|
| Páginas Analíticas | 24 |
| Medidas DAX | 71 |
| Linhas da Tabela Fato | +133.000 |
| Colunas da Tabela Fato | 41 (40 originais + 1 derivada no ETL) |
| Tabelas Fato | 1 |
| Tabelas Dimensão | 2 |
| Campi Mapeados | 33 |
| Ano Inicial da Série Histórica | 2013 |

---

## 📘 5) Glossário de Negócio

Esta seção existe para leitores não técnicos (recrutadores de RH, gestores, banca avaliadora) entenderem o significado de negócio dos principais indicadores, sem precisar interpretar código DAX.

| Termo | O que significa, em linguagem simples |
|---|---|
| **Ingressante** | Estudante que entrou em um curso do IFCE em determinado ano/período, cada matrícula nova conta como 1 ingressante. |
| **Matriculado** | Estudante que está ativo no curso no momento da consulta. |
| **Egresso com Êxito** | Estudante que **concluiu** o curso com sucesso (situação "Concluído" ou "Formado"). |
| **Egresso sem Êxito** | Estudante que **saiu do curso sem concluir**, abandono, cancelamento ou transferência. Equivale, na prática, à **evasão**. |
| **Taxa de Egressos com/sem Êxito** | Proporção de estudantes que concluíram (ou não) em relação ao total de ingressantes de um período, o principal indicador de sucesso/evasão institucional. |
| **Modalidade de Curso** | Formato de oferta: Subsequente, Integrado, Concomitante, Licenciatura, Bacharelado, Tecnologia, Especialização, Mestrado, Doutorado. |
| **Cota** | Tipo de reserva de vaga usada no processo seletivo (ex.: cota racial, renda, escola pública), usada para acompanhar políticas de inclusão. |
| **Renda Per Capita / Renda Familiar** | Faixas de renda declaradas pelo estudante, usadas em indicadores socioeconômicos. |
| **Coeficiente de Rendimento** | Nota/índice de desempenho acadêmico acumulado do estudante. |
| **Tempo de Curso** | Quantidade de semestres que o estudante levou (ou está levando) para concluir o curso. |
| **Moda (Curso, Cor, Turno, etc.)** | O valor mais frequente daquele atributo dentro do filtro aplicado. |

---

## 🗃️ 6) Entrada de Dados

**- Escolha:** usar a planilha Excel institucional já existente como única fonte de dados, em vez de solicitar acesso direto a um banco de dados ou construir uma nova fonte.

**- Por quê:** a Pró-Reitoria de Ensino (PROEN) já mantinha e atualizava essa planilha como parte do seu fluxo operacional. Exigir uma nova fonte de dados (banco relacional, API) criaria dependência de outra equipe (TI institucional) e atrasaria a entrega. Usar a fonte que a instituição já sabia operar significa que a equipe administrativa consegue manter o processo sozinha, sem depender de conhecimento técnico em SQL ou banco de dados.

**- Trade-off assumido conscientemente:** essa escolha introduz as limitações discutidas na seção 14 (processo manual, sem versionamento), uma decisão de custo-benefício típica de um primeiro MVP de BI institucional.

### Características da Base

| Característica | Valor |
|----------------|------:|
| Origem | Pró-Reitoria de Ensino (PROEN/IFCE) |
| Formato | Microsoft Excel (.xlsx) |
| Granularidade | 1 linha = 1 matrícula |
| Registros | +133.000 |
| Colunas Originais | 40 |
| Atualização | Manual, pela equipe administrativa |

```text
Pró-Reitoria de Ensino (PROEN)
              │
              ▼
  Microsoft Excel (.xlsx)
              │
              ▼
  Pipeline ETL (Power Query)
```

---

## 📋 7) Dicionário de Dados Completo

Lista completa das 41 colunas da tabela fato (`fFato`), incluindo a coluna calculada no ETL.

| # | Campo | Tipo | Descrição |
|---|--------|------|-----------|
| 1 | `cod_matricula` | Número | Identificador da matrícula |
| 2 | `Cod_Pessoa` | Número | Identificador único do estudante |
| 3 | `Código curso` | Texto | Código institucional do curso |
| 4 | `desc_curso` | Texto | Nome do curso |
| 5 | `Cod_Grau_Instrucao` | Texto | Código do grau de instrução |
| 6 | `Desc_Modalidade_Curso` | Texto | Modalidade de ensino |
| 7 | `Nivel_Ensino` | Texto | Nível de ensino |
| 8 | `Desc_Turno` | Texto | Turno do curso |
| 9 | `Forma de Ingresso` | Texto | Forma de ingresso do estudante |
| 10 | `Desc_Sit_Matricula` | Texto | Situação da matrícula — base de todas as medidas de fluxo |
| 11 | `ano_letivo_ini` | Número | Ano letivo de ingresso |
| 12 | `Ano_Let_Atual` | Número | Ano letivo atual |
| 13 | `Periodo_letivo_ini` | Número | Período letivo de ingresso |
| 14 | `Periodo_Atual` | Número | Período letivo atual |
| 15 | `Data_Inicio` | Data | Data de ingresso |
| 16 | `__Dt_Conclusao_Curso` | Data | Data de conclusão do curso |
| 17 | `Ano_Conclusao_1_Grau` | Número | Ano de conclusão do ensino fundamental |
| 18 | `Ano_Conclusao_2_Grau` | Número | Ano de conclusão do ensino médio |
| 19 | `Cidade Residência` | Texto | Município de residência |
| 20 | `Desc_Naturalidade` | Texto | Naturalidade |
| 21 | `DESC_NACIONALIDADE` | Texto | Nacionalidade |
| 22 | `Desc_Estado_Civil` | Texto | Estado civil |
| 23 | `Desc_Estado_Civil_Pais` | Texto | Estado civil dos pais |
| 24 | `sexo` | Texto | Sexo |
| 25 | `Dt_Nascimento` | Data | Data de nascimento |
| 26 | `Idade` | Número | Idade do estudante — **coluna calculada no ETL** |
| 27 | `Desc_Cor` | Texto | Cor/Raça |
| 28 | `Desc_Cota` | Texto | Tipo de cota |
| 29 | `necessidades_especiais` | Texto | Indicador de necessidade especial |
| 30 | `BOLSA_ESCOLA` | Texto | Recebimento de bolsa escolar |
| 31 | `BOLSA_FAMILIA` | Texto | Beneficiário do Bolsa Família |
| 32 | `Desc_renda_familiar` | Texto | Faixa de renda familiar |
| 33 | `Desc_Renda_Per_Capita` | Texto | Faixa de renda per capita |
| 34 | `Desc_Renda_Per_Capita_PNP` | Texto | Classificação PNP da renda per capita |
| 35 | `Desc_Renda_Per_Capita_SIG` | Texto | Classificação SIG da renda per capita |
| 36 | `Desc_Tipo_Escola_Origem` | Texto | Tipo de escola de origem |
| 37 | `Desc_Instituicao` | Texto | Instituição de origem |
| 38 | `Profissao` | Texto | Profissão informada pelo estudante |
| 39 | `Coeficiente_Rendimento` | Decimal | Coeficiente de rendimento acadêmico |
| 40 | `Percentual_Frequencia` | Decimal | Frequência acadêmica (%) |
| 41 | `Tempo_De_Curso` | Coluna Calculada (DAX) | Tempo de permanência no curso, em semestres |

---

## 🔄 8) Pipeline de ETL

Todo o processo de ETL foi desenvolvido em **Power Query (M)**. A decisão de fazer todo o tratamento de dados aqui — e não em DAX ou na origem — segue um princípio deliberado: **DAX calcula, Power Query prepara.** Se uma coluna precisa de limpeza ou padronização, ela é resolvida uma única vez no ETL; se um número precisa ser calculado dinamicamente conforme o filtro do usuário, ele vira medida DAX. Essa fronteira clara evita o erro comum de duplicar lógica de negócio em dois lugares diferentes do modelo.

```text
Base Institucional (Excel)
          │
          ▼
 Importação (Excel.Workbook)
          │
          ▼
 Padronização de Tipos
          │
          ▼
 Limpeza e Transformação
          │
          ▼
 Enriquecimento (coluna Idade)
          │
          ▼
 Validação (idade e ano letivo)
          │
          ▼
 Construção das Dimensões
          │
          ▼
 Modelo Dimensional
```

### 8.1 Importação e Tipagem

**- Escolha:** ler a planilha com `Excel.Workbook()` e tipar explicitamente cada uma das 40 colunas logo na importação, em vez de deixar o Power BI inferir os tipos automaticamente.

**- Por quê:** a inferência automática de tipos do Power Query é heurística, e, em uma base de 133 mil linhas, uma célula preenchida de forma diferente em uma linha isolada pode enganar o algoritmo de detecção e gerar erros silenciosos de tipo em produção. Tipar explicitamente elimina essa ambiguidade.

```m
Fonte = Excel.Workbook(File.Contents("...LISTAGEM DE DADOS.xlsx"), null, true),
Dados_Sheet = Fonte{[Item="Dados", Kind="Sheet"]}[Data],
#"Cabeçalhos Promovidos" = Table.PromoteHeaders(Dados_Sheet, [PromoteAllScalars=true]),
#"Tipo Alterado" = Table.TransformColumnTypes(#"Cabeçalhos Promovidos", {
    {"Cod_Pessoa", Int64.Type}, {"cod_matricula", Int64.Type},
    {"ano_letivo_ini", Int64.Type}, {"Dt_Nascimento", type date},
    {"Desc_Sit_Matricula", type text}, {"Coeficiente_Rendimento", type number},
    {"Percentual_Frequencia", type number} /* ... 40 colunas ao todo */
})
```

### 8.2 Limpeza e Padronização de Indicadores Binários

**- Escolha:** converter campos binários (0/1) em valores descritivos ("Sim"/"Não") já na camada de ETL.

**- Por quê:** o público final do dashboard (gestores acadêmicos) não deveria precisar saber que "1" significa "recebe Bolsa Família". Resolver isso na fonte, uma única vez, evita que a mesma tradução precise ser repetida em toda medida ou visual que usa esse campo, um ganho direto de manutenibilidade.

| Valor Original | Valor Transformado |
|----------------|--------------------|
| `1` | `Sim` |
| `0` | `Não` |
| `null` | `Não informado` / `Nenhuma` |

```m
#"Tipo Alterado1" = Table.TransformColumnTypes(#"Colunas Renomeadas", {{"BOLSA_FAMILIA", type text}}),
#"Valor Substituído1" = Table.ReplaceValue(#"Tipo Alterado1", null, "Não", Replacer.ReplaceValue, {"BOLSA_FAMILIA"}),
#"Valor Substituído2" = Table.ReplaceValue(#"Valor Substituído1", "1", "Sim", Replacer.ReplaceText, {"BOLSA_FAMILIA"}),
#"Valor Substituído3" = Table.ReplaceValue(#"Valor Substituído2", "0", "Não", Replacer.ReplaceText, {"BOLSA_FAMILIA"})
```

O mesmo padrão é replicado para `BOLSA_ESCOLA` e `necessidades_especiais`, e `Text.Proper()` normaliza a grafia de nomes de instituições de origem, outro problema clássico de dado digitado manualmente por múltiplas pessoas ao longo de anos.

### 8.3 Enriquecimento — Coluna Calculada `Idade`

**- Escolha:** calcular a `Idade` uma única vez, no ETL, em vez de calculá-la sob demanda em cada medida DAX que precisasse dela.

**- Por quê:** a idade é usada em vários pontos do dashboard (perfil típico, moda de idade, faixas etárias). Calculá-la em Power Query em vez de repetir `DATEDIFF` em múltiplas medidas centraliza a lógica em um único lugar, se a regra de cálculo mudar no futuro, muda-se em um só ponto, não em N medidas.

```m
#"Personalização Adicionada" = Table.AddColumn(#"Colocar Cada Palavra Em Maiúscula", "Idade", each
    if Date.Year([Dt_Nascimento]) < [ano_letivo_ini]
        then [ano_letivo_ini] - Date.Year([Dt_Nascimento])
        else null
),
#"Tipo Alterado3" = Table.TransformColumnTypes(#"Personalização Adicionada", {{"Idade", Int64.Type}})
```

### 8.4 Validação de Qualidade

**- Escolha:** filtrar estudantes com idade fora da faixa 13–95 anos e ano letivo de ingresso fora de 1980–2025.

**- Por quê:** uma base preenchida manualmente ao longo de mais de uma década inevitavelmente contém erros de digitação (datas de nascimento trocadas, anos digitados incorretamente). Sem essa validação, um único outlier poderia distorcer a "idade média" exibida em todo o dashboard. A faixa foi definida com base no domínio de negócio (idade mínima legal para cursos técnicos e máxima plausível para um estudante), não arbitrariamente.

```m
#"Linhas Filtradas"  = Table.SelectRows(#"Tipo Alterado3", each [Idade] >= 13 and [Idade] <= 95),
#"Linhas Filtradas1" = Table.SelectRows(#"Linhas Filtradas", each [ano_letivo_ini] >= 1980 and [ano_letivo_ini] <= 2025)
```

### 8.5 Construção das Dimensões

- **dCalendario**

**- Escolha:** gerar a dimensão de calendário dinamicamente com `List.Dates()`, entre 2013 e o ano corrente, em vez de uma tabela estática com datas fixas.

**- Por quê:** uma tabela de calendário estática precisaria ser editada manualmente todo ano. Gerá-la dinamicamente a partir de `DateTime.LocalNow()` significa que o modelo se estende sozinho a cada nova atualização, com zero manutenção futura nesse ponto, e habilita nativamente as funções de inteligência temporal do Power BI (`PREVIOUSYEAR`, `ISONORAFTER`).

```m
let
    AnoInicial = 2013,
    AnoFinal   = Date.Year(DateTime.LocalNow()),
    DataInicial = Date.StartOfYear(#date(AnoInicial, 1, 1)),
    DataFinal   = Date.EndOfYear(#date(AnoFinal, 12, 31)),
    QtdeDias    = Duration.Days(DataFinal - DataInicial) + 1,
    Datalist    = List.Dates(DataInicial, QtdeDias, #duration(1,0,0,0)),
    ConvertTabela = Table.FromList(Datalist, Splitter.SplitByNothing(), null, null, ExtraValues.Error),
    AlteraTipo    = Table.TransformColumnTypes(ConvertTabela, {{"Column1", type date}}),
    RenomeiaColuna = Table.RenameColumns(AlteraTipo, {"Column1", "Data"}),
    Ano      = Table.AddColumn(RenomeiaColuna, "Ano", each Date.Year([Data]), Int64.Type),
    Mes      = Table.AddColumn(Ano, "Mes", each Date.Month([Data]), Int64.Type),
    Trimestre = Table.AddColumn(Mes, "Trimestre", each Date.QuarterOfYear([Data]), Int64.Type),
    Semestre = Table.AddColumn(Trimestre, "Semestre", each if Date.Month([Data]) <= 6 then 1 else 2, Int64.Type)
    /* + Nome_Mes, Dia_Mes, Dia_Ano, Dia_Semana, Nome_Dia_Semana, Semana_Ano, Semana_Mes, Bimestre */
in
    Semestre
```

- **dCampus**

**- Escolha:** extrair o campus para uma dimensão própria com `#table`, mapeando cada um dos 33 campi ao seu município, em vez de manter o nome do campus só como uma coluna de texto na tabela fato.

**- Por quê:** Extrair `dCampus` reduz redundância, e principalmente **habilita filtros geográficos e visuais de mapa corretos**, já que o Power BI precisa de uma tabela de localização própria para funcionar bem com o visual de mapa usado nas Estatísticas Gerais.

```m
dCampus = #table(
    type table [Campus = text, Cidade = text],
    {
        {"Campus Fortaleza", "Fortaleza"},
        {"Campus Sobral", "Sobral"},
        {"Campus Juazeiro Do Norte", "Juazeiro Do Norte"},
        {"Campus Crato", "Crato"}
        /* ... 33 registros ao todo */
    }
)
```

### 8.6 Principais Funções M Utilizadas

| Função | Finalidade |
|---------|------------|
| `Excel.Workbook()` | Importação da planilha |
| `Table.PromoteHeaders()` | Promoção dos cabeçalhos |
| `Table.TransformColumnTypes()` | Definição dos tipos de dados |
| `Table.ReplaceValue()` | Padronização de valores binários |
| `Table.AddColumn()` | Criação da coluna `Idade` |
| `Table.SelectRows()` | Validação (idade e ano letivo) |
| `List.Dates()` | Geração da dimensão calendário |
| `Date.QuarterOfYear()` / `Date.WeekOfYear()` | Atributos temporais derivados |
| `Text.Proper()` | Normalização de nomes de instituições |

---

## 💠 9) Modelagem Dimensional e Modularidade

**- Escolha:** estruturar o modelo em **Star Schema**, com uma tabela fato e duas dimensões, em vez de manter tudo em uma única tabela larga (a planilha original).

**- Por quê:** o motivo mais forte para o Star Schema neste projeto não é apenas performance (embora ela melhore), é **modularidade**. Cada peça do sistema tem uma responsabilidade isolada e pode evoluir sem quebrar as demais:

- Se a instituição abrir um novo campus, só `dCampus` muda, nenhuma medida DAX ou visual precisa ser tocado.
- Se um novo ano letivo começar, `dCalendario` se estende sozinha, nenhuma alteração de código.
- Se uma regra de negócio mudar (por exemplo, o que conta como "evasão"), só a medida DAX correspondente muda, o ETL e o modelo de dados permanecem intactos.
- Se a fonte de dados migrar de Excel para um banco relacional no futuro, apenas a etapa de importação (seção 8.1) precisa ser reescrita, todo o resto do pipeline (dimensões, medidas, dashboard) continua funcionando sem alteração.

Essa separação em camadas independentes e substituíveis é o mesmo princípio de modularidade usado em arquitetura de software (baixo acoplamento, alta coesão), aplicado a um modelo de dados analítico.

```text
                 dCalendario
                      │  1:N
                      ▼
              ┌───────────────────┐
              │       fFato       │
              └───────────────────┘
                      ▲  1:N
                      │
                  dCampus
```

| Tabela | Papel | Granularidade / Registros |
|---|---|---|
| `fFato` | Fato | 1 linha por matrícula · +133.000 linhas · 41 colunas |
| `dCalendario` | Dimensão | 1 linha por dia · série contínua desde 2013 |
| `dCampus` | Dimensão | 1 linha por campus · 33 registros |

| Origem | Destino | Cardinalidade |
|---------|---------|---------------|
| `dCalendario` | `fFato` | 1:N |
| `dCampus` | `fFato` | 1:N |


## 🧮 10) Camada DAX

**- Escolha:** centralizar as 71 medidas em uma tabela lógica dedicada, **`Medidas_Organizadas`**, desconectada de qualquer tabela física do modelo.

**- Por quê:** sem essa tabela, o Power BI espalharia as medidas dentro das tabelas onde foram criadas primeiro, dificultando localizar "aquela medida de percentual de evasão" em um modelo com 71 delas. Uma tabela dedicada, sem linhas, existe só para organizar visualmente o painel de campos.

A distribuição das medidas por categoria funcional:

| Categoria | Quantidade | Propósito |
|---|---:|---|
| Indicadores Absolutos | 19 | Contagens de fluxo acadêmico e perfil (`Ingressantes`, `QTD_Brancos`, `QTD_Deficientes`...) |
| Percentuais e Proporções | 17 | Relações e taxas com tratamento seguro de divisão (`PCT_Concluintes`, `Relação Curso/IES`...) |
| Estatísticos (moda / média) | 22 | Perfil típico do estudante por dimensão (`Moda_Cor`, `Moda_Curso`, `media_idade`...) |
| Inteligência Temporal | 12 | Acumulados, variações e último período disponível |

> 📊 A **tabela completa com as 71 medidas e suas expressões DAX** está disponível em [`docs/dax_measures.csv`](docs/dax_measures.csv)

### 10.1 Indicadores Absolutos

**- Escolha:** basear todas as contagens de fluxo acadêmico em um único campo de origem, `Desc_Sit_Matricula`, agrupando seus valores em três categorias de negócio (Ingressante, Egresso com Êxito, Egresso sem Êxito).

**- Por quê:** ter uma única fonte de verdade para "o que é evasão" evita que diferentes páginas do dashboard usem critérios diferentes.

```dax
Egressos C/ Êxito =
COUNTROWS(
    FILTER(
        fFato,
        fFato[Desc_Sit_Matricula] IN {"Concluído", "Formado"}
    )
)

Egressos S/ Êxito =
COUNTROWS(
    FILTER(
        fFato,
        fFato[Desc_Sit_Matricula] IN {
            "Abandono", "Transferido Externo", "Transferido Interno",
            "Cancelado Voluntariamente", "Cancelado Compulsoriamente",
            "Não Concluído", "Transferido SUAP"
        }
    )
)

Ingressantes = COUNT(fFato[cod_matricula])
```

### 10.2 Percentuais e Proporções

**- Escolha:** usar `DIVIDE()` em vez do operador `/` em toda medida percentual.

**- Por quê:** `DIVIDE()` retorna um valor alternativo (por padrão, em branco) em caso de divisão por zero, em vez de lançar um erro que quebraria visuais inteiros do dashboard quando um filtro resultasse em zero ingressantes (por exemplo, um campus recém-criado sem histórico).

```dax
PCT_Concluintes = DIVIDE([Egressos C/ Êxito], [Ingressantes])

Relação Não branco/Brancos = IFERROR([QTD_Brancos]/[QTD_Não_Brancos], 0)
```

### 10.3 Indicadores Estatísticos (Moda)

**- Escolha:** implementar todas as 21 medidas de "moda" (curso mais comum, cor/raça mais frequente, turno mais frequente etc.) com o mesmo padrão de código `MINX + TOPN + ADDCOLUMNS`.

**- Por quê:** DAX não tem uma função nativa de moda. Ao reutilizar exatamente o mesmo padrão para todas as 21 medidas (trocando apenas a coluna de referência), qualquer pessoa que entenda uma dessas medidas entende automaticamente as outras 20. Essa consistência de padrão é uma escolha deliberada de manutenibilidade.

```dax
Moda_Cor =
MINX(
    TOPN(
        1,
        ADDCOLUMNS(
            VALUES(fFato[Desc_Cor]),
            "Frequency", CALCULATE(COUNT(fFato[Desc_Cor]))
        ),
        [Frequency],
        0
    ),
    fFato[Desc_Cor]
)
```

### 10.4 Inteligência Temporal

**- Escolha:** implementar medidas de "acumulado" e "último ano disponível" com `ALLSELECTED` + `ISONORAFTER` + `LASTNONBLANK`, em vez de fixar o ano mais recente manualmente no código.

**- Por quê:** fixar o ano manualmente (ex.: `= CALCULATE([PCT_Concluintes], 'dCalendario'[Ano] = 2023)`) exigiria editar a medida todo ano. `LASTNONBLANK` identifica automaticamente qual é o período mais recente com dados, então a medida nunca fica desatualizada, reduzindo a manutenção futura do modelo.

```dax
Acumulado_PCT_Concluintes =
CALCULATE(
    [PCT_Concluintes],
    FILTER(
        ALLSELECTED('dCalendario'[Data].[Ano]),
        ISONORAFTER('dCalendario'[Data].[Ano], MAX('dCalendario'[Data].[Ano]), DESC)
    )
)

ultimo_ano_concluintes =
VAR UltimoAnoSelecionado =
    LASTNONBLANK(
        'dCalendario'[Data].[Ano],
        CALCULATE(
            [PCT_Concluintes],
            FILTER(
                ALLSELECTED('dCalendario'[Data].[Ano]),
                ISONORAFTER('dCalendario'[Data].[Ano], MAX('dCalendario'[Data].[Ano]), DESC)
            )
        )
    )
RETURN
CALCULATE([% anterior Concluintes], 'dCalendario'[Data].[Ano] = UltimoAnoSelecionado)

QTD_concluintes_Ano_Anterior = CALCULATE([Egressos S/ Êxito], PREVIOUSYEAR(dCalendario[Data]))
```

### 10.5 Principais Funções DAX Utilizadas

| Função | Finalidade |
|---------|------------|
| `CALCULATE()` | Alteração de contexto de filtro |
| `FILTER()` | Filtragem de registros |
| `COUNTROWS()` / `COUNT()` | Contagem de linhas / valores |
| `DIVIDE()` | Divisão com tratamento de erro |
| `VALUES()` / `ADDCOLUMNS()` / `TOPN()` / `MINX()` | Cálculo de moda |
| `PREVIOUSYEAR()` | Comparação ano a ano |
| `ALLSELECTED()` | Preservação de contexto de filtro em acumulados |
| `ISONORAFTER()` | Construção de acumulados |
| `LASTNONBLANK()` | Identificação do último período com dados |
| `IFERROR()` | Tratamento de exceções |

---

## 🎨 11) Design e UX/UI

**- Escolha central desta seção:** toda a identidade visual do dashboard (ícones do menu, botões de navegação, paleta de cores, cartões de "perfil típico") foi **desenhada do zero no Microsoft PowerPoint** e depois importada como imagem/plano de fundo para o Power BI, em vez de usar os visuais e ícones nativos padrão do Power BI.

**- Por quê essa escolha:** os visuais nativos do Power BI (botões de navegação padrão, ícones de biblioteca genérica) são imediatamente reconhecíveis como "feitos no Power BI" e limitam a identidade visual a poucas opções de estilo. Desenhar os elementos no PowerPoint deu controle total sobre:

- **Consistência de marca:** a paleta verde institucional do IFCE é aplicada uniformemente em todas as 24 páginas. Cabeçalho, ícones de menu e cartões seguem exatamente o mesmo tom de verde, o que amarra visualmente o dashboard como pertencente à instituição.
- **Iconografia sob medida:** cada item do menu (Estatísticas Gerais, Curso, Instituição, Ingressante, Matriculado, Egresso com/sem Êxito) tem um ícone customizado e semanticamente óbvio - um capelo para egresso, uma prancheta para estatísticas - reduzindo a curva de aprendizado para um gestor que abre o dashboard pela primeira vez.
- **Hierarquia visual clara:** o menu de navegação fica fixo à esquerda em todas as páginas, com o item ativo destacado, dando ao usuário uma "bússola" constante de onde ele está dentro das 24 páginas - um padrão de UX equivalente a uma barra lateral de aplicativo (sidebar navigation).
- **Redução de carga cognitiva:** o mesmo padrão de layout (título no topo, filtros no canto superior direito, conteúdo em grade de cartões) se repete em todas as páginas, uma vez que o usuário aprende a ler uma página, ele sabe ler as outras 23.

### 11.1 Princípios de UX Aplicados

| Princípio | Como aparece no dashboard |
|---|---|
| **Consistência** | Mesmo cabeçalho, mesma paleta de cores e mesma posição de menu em todas as 24 páginas |
| **Reconhecimento em vez de memorização** | Ícones semanticamente ligados ao conteúdo (capelo = egresso, mapa = geografia) em vez de rótulos genéricos |
| **Progressive disclosure** | Cada seção temática (Ingressante, Matriculado, Egresso) usa sub-abas para separar visão geral, perfil demográfico e proporções — o usuário não vê tudo de uma vez |
| **Reutilização de padrão de interação** | O seletor de "indicador escolhido" (Não Brancos/Brancos, Feminino/Masculino, Deficientes/Sem deficiência) é o mesmo componente reaproveitado em Ingressante, Matriculado e Egresso, o usuário aprende a interação uma vez e a aplica em todo o dashboard |
| **Feedback visual imediato** | Cartões de "perfil típico" resumem, em texto simples, o que os gráficos ao lado mostram em números — atendendo tanto o usuário que gosta de números quanto o que prefere leitura direta |

> 🖼️ O arquivo de design original (`design/Design - TCC.pptx`) está incluído neste repositório, ele documenta o processo de criação dos ícones e cartões antes da exportação para o Power BI, e é uma evidência direta de habilidade em design de interface fora do ecossistema nativo da ferramenta de BI.

### 11.2 Arquitetura de Interação (Bookmarks e Botões)

Além da identidade visual estática (seção 11.1), o dashboard usa **bookmarks do Power BI combinados com botões de ação** para simular comportamentos de aplicativo que o Power BI não oferece nativamente. Quatro padrões se repetem ao longo das 24 páginas:

**a) Painel de filtros sob demanda**

**- Escolha:** substituir o painel de filtros nativo do Power BI por um painel customizado, acionado por um botão de funil no canto superior direito, que sobrepõe a tela com todos os filtros (Ano de Ingresso, Idade, Cor/Raça, Modalidade, Situação de Matrícula, Escola de Origem, Cota, Bolsa Família, Sexo, entre outros) organizados em grade, com um botão de fechar (X) dedicado.

**- Por quê:** o painel de filtros nativo do Power BI ocupa espaço fixo na lateral da tela e é visualmente genérico. Um painel sob demanda, que só aparece quando o gestor precisa dele, libera espaço de tela para os gráficos no uso cotidiano e reforça a identidade visual construída no PowerPoint (seção 11.1), em vez de misturar dois estilos visuais na mesma página.

**b) Sub-navegação por ícones dentro de cada seção**

**- Escolha:** em seções como Estatísticas Gerais, Ingressante, Matriculado e Egresso, um conjunto de ícones no canto superior direito (mapa, pizza, globo) alterna entre sub-visões — Geral, Relação, Territorial — sem recarregar a página nem perder os filtros já aplicados. O ícone da sub-visão ativa recebe um destaque visual (fundo mais claro).

**- Por quê:** isso evita que o usuário precise navegar pelo menu principal para ver um recorte diferente do mesmo tema, e o destaque no ícone ativo dá a mesma função de uma aba selecionada — o usuário sempre sabe em que sub-visão está, sem precisar ler o título da página.

**c) Seletor de indicador reaproveitável**

**- Escolha:** um painel "Escolha um indicador" (Não Brancos/Brancos, Média de Idade, Deficientes/Sem def., Feminino/Masculino, Ingressante/Matriculado) troca o conteúdo de um gráfico ao clicar, em vez de exigir uma página nova para cada recorte demográfico.

**- Por quê:** é o mesmo mecanismo de bookmark + botão do item (a), reaplicado. Essa reutilização de padrão é o que permite ao dashboard cobrir dezenas de recortes analíticos em 24 páginas em vez de 40+, como já detalhado na seção 12 — menos páginas para o usuário aprender a navegar, e menos superfície para manter.

**d) Cartões de KPI com intervalo controlável**

**- Escolha:** na tela de variação (Matriculados, Egressos, Cursos, Concluintes), um seletor de intervalo de "Ano" recalcula dinamicamente quatro cartões ao mesmo tempo — Variação no Período, Média do Período e Último Ano — em vez de apresentar números fixos calculados uma única vez.

**- Por quê:** transforma um KPI estático em uma ferramenta de análise de tendência, permitindo ao gestor comparar, por exemplo, a variação de concluintes entre 2015–2020 e 2018–2023 sem sair da página ou pedir um novo relatório.

Esses quatro padrões compartilham a mesma base técnica (bookmarks do Power BI acionados por botões), o que significa que o esforço de implementação de um se replica nos demais — mais um exemplo do princípio de reutilização de padrão discutido na seção 10.3 para as medidas de moda, agora aplicado à camada de interação.

---

## 🖥️ 12) Dashboard: Páginas e Navegação

**🔗 Link público:** [Dashboard](https://app.powerbi.com/view?r=eyJrIjoiNjNkY2MwNjMtOGNiZi00NmRjLWFlN2YtOGVlMjYxNjgyNGIxIiwidCI6IjI0YjcyZmM0LWNhZWMtNDllMi1iMGE3LTcyNjY3NTQxYWE5MyJ9)

O relatório é dividido em **7 seções temáticas**, acessadas por um menu de navegação fixo (desenhado no PowerPoint, seção 11), totalizando **24 páginas**:

| Seção | Foco analítico | Sub-visões |
|---|---|---|
| **Estatísticas Gerais** | Visão consolidada do fluxo acadêmico (ingressantes, matriculados, egressos) por ano e campus | Tabela, gráficos, mapa, KPIs de variação |
| **Curso** | Indicadores por curso: matrículas, tempo médio de formação, cursos ofertados por ano | Tabela + gráficos comparativos |
| **Instituição** | Ranking de campi por ingressantes, egressos e cursos ofertados | Gráficos de barra + tabelas |
| **Ingressante** | Perfil do estudante no momento do ingresso (demografia, geografia, modalidade) | 4 visões: geral, perfil, proporções, mapa |
| **Matriculado** | Perfil do estudante atualmente matriculado | 4 visões: geral, perfil, proporções, mapa |
| **Egresso com Êxito** | Perfil de quem concluiu o curso | 5 visões, incluindo relação com ano de ingresso vs. ano de conclusão |
| **Egresso sem Êxito** | Perfil de evasão/abandono, com filtro avançado multi-critério | 5 visões + painel de filtros dedicado |

**- Escolha:** cada seção de perfil (Ingressante, Matriculado, Egresso) reutiliza o mesmo visual dinâmico de "indicador escolhido" em vez de criar uma página separada para cada recorte demográfico (uma página só para raça, outra só para gênero, etc.).

**- Por quê:** isso evitaria multiplicar 24 páginas para 40+ páginas, tornando a navegação exaustiva. Um único visual controlado por botões de seleção resolve o mesmo problema analítico sem sobrecarregar o menu.

---

## ✅ 13) Boas Práticas e Habilidades Demonstradas

| Competência | Onde aparece no projeto |
|---|---|
| Engenharia de dados / ETL | Pipeline completo em Power Query, com tipagem explícita, limpeza e validação (seção 8) |
| Modelagem dimensional e pensamento modular | Star Schema com camadas independentes e substituíveis (seção 9) |
| Linguagem DAX avançada | 71 medidas, incluindo inteligência temporal e cálculo de moda sem função nativa (seção 10) |
| Design de interface / UX fora do ecossistema nativo | Identidade visual completa desenhada no PowerPoint (seção 11) |
| Data storytelling | 24 páginas organizadas pela jornada do estudante (ingresso → permanência → conclusão/evasão) |
| Pensamento crítico sobre qualidade de dados | Limitações identificadas e documentadas com transparência (seção 14) |
| Consciência de governança de dados | Seção dedicada, incluindo a decisão consciente de publicar o dashboard e não publicar o modelo bruto (seção 15) |
| Comunicação técnica escrita | Este próprio README, documentando o motivo de cada decisão |

Princípios técnicos aplicados ao longo do modelo:
- **Separação de responsabilidades:** ETL prepara, DAX calcula, design apresenta, nenhuma camada faz o trabalho da outra.
- **Tratamento seguro de divisão** com `DIVIDE()` / `IFERROR()` em todas as medidas percentuais.
- **Reutilização de padrão** nas 21 medidas de moda e no seletor de indicador do design, menos código único para manter.
- **Dimensões dinâmicas** (`dCalendario`) que se estendem sozinhas, sem manutenção manual anual.

---

## ⚠️ 14) Limitações e Premissas Conhecidas

- **Formatação inconsistente em medidas percentuais.** Algumas medidas de "relação" ou "% anterior" (`Relação Não branco/Brancos`, `PCT_cursos`, `% anterior cursos`, `Relação Matriculados/Ingressantes`) não têm `DEFAULT_FORMAT_STRING` configurado como percentual, podendo exibir `0,45` em vez de `45%`.
- **Ano corrente com dados parciais.** Os últimos anos da série tendem a mostrar "Egressos" artificialmente baixos e "Matriculados" artificialmente altos, porque o ciclo acadêmico daquele ano ainda não havia se encerrado.
- **Fonte de dados manual e sem versionamento.** O processo depende de upload manual de planilha, sujeito a erro humano e sem histórico de versões para auditoria.
- **`dCampus` é uma tabela estática.** Novos campi exigem alteração manual do código M.
- **Critério de desempate em medidas de moda não documentado.** As 21 medidas `Moda_*` usam `MINX`, cujo desempate em caso de frequência igual segue o menor valor, sem essa regra estar formalizada como decisão de negócio.

---

## 🔐 15) Segurança e Governança de Dados

O link do dashboard publicado é **público** — qualquer pessoa com a URL visualiza os dados, sem autenticação institucional. Essa publicação foi feita com conhecimento e aprovação da orientação acadêmica do trabalho, e o link já constava no artigo científico originado deste projeto. O link público facilita a avaliação do projeto por banca, professores e, agora, recrutadores, sem exigir que cada avaliador tenha uma conta institucional do Power BI.

**Duas decisões de governança foram tomadas deliberadamente neste repositório:**

1. **O dashboard (agregado) é público, mas o modelo bruto (`.pbix`) não é.** O `.pbix` não foi incluído neste repositório porque, diferente do dashboard, ele carrega o modelo de dados completo — as 133 mil linhas com todas as 41 colunas navegáveis livremente, fora das agregações e filtros já aplicados nos visuais publicados. Publicar o `.pbix` exporia o dado em um nível de granularidade que o dashboard, por design, não expõe.
2. **RLS (Row-Level Security) não foi implementado**, porque o escopo do projeto é um dashboard institucional único, não uma ferramenta de acesso segmentado por campus. Em um cenário de produção real, com múltiplos gestores locais, a recomendação seria publicar via Power BI Service com autenticação (Azure AD) e RLS por `dCampus[Campus]`, para que cada gestor visualize apenas os dados de sua unidade — mas isso está fora do escopo de um TCC/portfólio.

---

## 🗂️ 16) Estrutura do Repositório

```text
.
├── README.md                          # este documento
├── LICENSE
├── docs/
│   ├── dax_measures.csv               # export completo das 71 medidas (via DAX Studio)
│   ├── modelo_dimensional.png         # diagrama de relacionamentos
│   ├── IFCE_Dashboard_Paginas.pdf     # PDF com as 24 páginas completas do dashboard
│   └── screenshots/                   # seleção de prints em .png para exibição direta no README
├── design/
│   └── Design - TCC.pptx              # arquivo PowerPoint com todo o design de ícones e navegação
└── power_query/
    ├── dCalendario.pq
    ├── dCampus.pq
    └── fFato.pq
```

> 💡 O arquivo `.pbix` do projeto não está incluído neste repositório — ver seção 15 para o porquê dessa decisão.

---

## ▶️ 17) Como Reproduzir o Projeto

A planilha original é uma base institucional fornecida pela PROEN/IFCE mediante autorização, portanto não é redistribuível — não é algo que terceiros consigam obter diretamente. Reproduzir o projeto, então, significa recriar o modelo a partir dos artefatos disponíveis neste repositório, usando uma base própria com a mesma estrutura de colunas, não abrir um arquivo já pronto com os dados reais:

1. Monte uma planilha própria (real ou fictícia) seguindo o schema documentado na seção 7 — mesmas 40 colunas originais, mesmos nomes e tipos de campo (`ano_letivo_ini`, `Desc_Sit_Matricula`, `sexo`, `Desc_Cor` etc.), em uma aba chamada `Dados`.
2. No Power BI Desktop, importe essa planilha e recrie o pipeline de ETL usando os arquivos `.pq` disponíveis em `power_query/` como referência (`dCalendario.pq`, `dCampus.pq`, `fFato.pq`) — cada um documenta as transformações descritas na seção 8.
3. Recrie as 71 medidas DAX a partir do catálogo completo em [`docs/dax_measures.csv`](docs/dax_measures.csv), organizando-as em uma tabela dedicada (`Medidas_Organizadas`), como descrito na seção 10.
4. Confirme os relacionamentos entre `fFato`, `dCalendario` e `dCampus` conforme o diagrama em `docs/modelo_dimensional.png`.
5. Consulte `design/Design - TCC.pptx` para recriar a identidade visual (ícones, botões e cartões) antes de montar as páginas do relatório.
6. Publique no Power BI Service (com autenticação institucional, não link público, se for uso real — ver seção 15) ou explore localmente as 24 páginas do relatório com sua própria base.

**Pré-requisitos:** Power BI Desktop atualizado; uma base de dados própria com o schema da seção 7; (opcional) DAX Studio para importar o catálogo de medidas.

---

## 🚀 18) Roadmap / Melhorias Futuras

- [ ] Corrigir a formatação de exibição das medidas percentuais sem `DEFAULT_FORMAT_STRING`.
- [ ] Criar medidas de clusterização de risco de evasão.
- [ ] Automatizar a exportação do catálogo de medidas DAX a cada atualização (via DAX Studio / Tabular Editor).

---

## 📄 19) Licença e Contato

Este projeto foi desenvolvido como Trabalho de Conclusão de Curso, com base em dados reais fornecidos pela Pró-Reitoria de Ensino do IFCE.
