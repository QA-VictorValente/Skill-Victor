# 🚀 Skill Victor v2.0 — Engenharia de Qualidade (QA Sênior)

[![Azure DevOps](https://img.shields.io/badge/Azure_DevOps-REST_API_v7.1-blue?logo=azuredevops)](https://dev.azure.com/izzyway/ERP/)
[![ERP Web](https://img.shields.io/badge/ERP_Web-Headed_Browser-orange)](https://qa.izzyway.com.br/)
[![Microsoft Teams](https://img.shields.io/badge/Microsoft_Teams-Notificações_Oficiais-purple?logo=microsoftteams)](https://teams.microsoft.com/)
[![License: Proprietary](https://img.shields.io/badge/License-Proprietary-red)]()

Repositório oficial da **Skill Victor**, agente de Engenharia de Qualidade (QA Sênior) desenvolvido especificamente para o ecossistema do ERP IzzyWay (ERP Web, PDV Desktop, Azure DevOps e Microsoft Teams).

---

## 📋 Sumário
- [Visão Geral](#-visão-geral)
- [Arquitetura Híbrida](#-arquitetura-híbrida)
- [Fluxograma Completo dos Comandos](#-fluxograma-completo-dos-comandos)
- [Comandos Slash Disponíveis](#-comandos-slash-disponíveis)
- [Regras Rígidas de Colunas e Ambientes](#-regras-rígidas-de-colunas-e-ambientes)
- [Estrutura do Projeto](#-estrutura-do-projeto)
- [Guia de Configuração e Instalação](#-guia-de-configuração-e-instalação)
- [Segurança e Sanitização](#-segurança-e-sanitização)

---

## 🎯 Visão Geral
A **Skill Victor** atua sob **modo supervisionado por etapas**. Ela investiga códigos e pull requests, elabora especificações técnicas e matrizes de teste (Quality Activity), executa testes funcionais ponta a ponta no navegador visual real, reporta bugs cirúrgicos para o desenvolvedor responsável e gerencia as transições de status no Azure DevOps e notificações no Microsoft Teams.

---

## 🏛️ Arquitetura Híbrida

1. **Azure DevOps REST API (v7.1):**
   - 100% automatizado via API oficial do Azure DevOps (`https://dev.azure.com/izzyway/ERP/_apis/`).
   - Consultas de PBIs e Work Items instantâneas.
   - Criação e atualização de cartões de **Quality Activity** (sempre atribuídos a `VICTOR SOUZA` e vinculados à tarefa).
   - Upload de capturas de tela e evidências diretamente no repositório de anexos do Azure.
   - Postagem de comentários padronizados em Discussão.
   - Movimentação de colunas do Kanban com preservação rigorosa do desenvolvedor original.

2. **ERP Web & PDV Desktop (Browser Visual em Modo Headed):**
   - Navegação real pelo sistema através de ferramentas de emulação de navegador (`agent-browser`).
   - Teste funcional de telas, formulários, grids, validações, modais e relatórios.
   - Coleta de evidências visuais (PNG) para documentação no Azure.

3. **Microsoft Teams (Browser Visual):**
   - Notificações oficiais disparadas no canal `Desenvolvimento > 11. Solicitação de Versões` para deploys em Pre-Prod (`PR para Pre-Prod`) e Produção (`PR para MAIN`).

---

## 🔄 Fluxograma Completo dos Comandos

```mermaid
flowchart TD
    Start(["Início da Demanda / Ticket"]) --> Select{"Qual comando executar?"}

    %% /ANALISE
    Select -->|"/analise <ID>"| AN["<b>/analise &lt;ID&gt;</b> (Investigação & Documentação)<br/><i>Escopo: Código até o fim da documentação no Azure</i>"]
    
    AN --> AN1["1. Git/Commits: Análise de código e PRs afetados"]
    AN1 --> AN2["2. Azure API: Consulta PBI e vínculos"]
    AN2 --> AN3["3. Gera Artefatos Locais:<br/>• QUALITY_ACTIVITY_&lt;ID&gt;.txt (H2/H3)<br/>• TC_&lt;Modulo&gt;_&lt;ID&gt;_&lt;Data&gt;.csv"]
    AN3 --> AN4["4. Azure API: Cria ou atualiza Quality Activity<br/>(Child de &lt;ID&gt;, Victor Souza, State: In Progress)"]
    AN4 --> AN5{"Qual é o ambiente da tarefa?"}
    
    AN5 -->|"Demanda Normal (Coluna QA)"| ENV_QA["Ambiente QA Web<br/>(qa.izzyway.com.br)"]
    AN5 -->|"Hotfix ou Coluna Pre-Prod"| ENV_PP["Ambiente Pre-Prod Web<br/>(preprod.izzyway.com.br)"]
    
    ENV_QA & ENV_PP --> AN6["5. Browser Visual: Executa todos os Casos de Teste (TCs)"]
    AN6 --> AN7["6. Azure API: Upload de evidências (PNG) e relatório em discussão<br/><i>(na QA e na Tarefa Principal)</i>"]
    AN7 --> AN_STOP["<b>FIM DO /ANALISE:</b> Card principal <b>NÃO MUDA DE COLUNA</b>.<br/>Apresenta relatório e aguarda comando de decisão."]

    %% DECISÃO APÓS /ANALISE
    AN_STOP --> Decisao{"Resultado dos Testes?"}

    %% CAMINHO ERRO
    Decisao -->|"Reprovado em QA ou Pre-Prod"| ER["<b>/erro &lt;ID&gt;</b> (Abertura de Defeitos)"]
    Select -->|"/erro <ID>"| ER
    ER --> ER1["1. Apresenta defeitos encontrados para Victor"]
    ER1 --> ER2["2. Azure API: Cria Bugs individuais atribuídos ao Dev"]
    ER2 --> ER3["3. Gera BUG_&lt;ID&gt;_&lt;Descricao&gt;.txt & script cirúrgico"]
    ER3 --> ER4["4. Azure API: Move tarefa para coluna 'Correção'<br/><i>(Dev original rigorosamente preservado)</i>"]
    ER4 --> ER5["5. QA permanece em 'In Progress' aguardando correção<br/><b>Teams: NÃO ACIONA</b>"]
    ER5 --> DevFix["Desenvolvedor realiza correção no código"]
    DevFix --> RET["<b>/reteste &lt;ID&gt;</b> (Revalidação)"]

    %% CAMINHO RETESTE
    Select -->|"/reteste <ID>"| RET
    RET --> RET1["1. Browser Visual: Revalida apenas os cenários corrigidos no ERP"]
    RET1 --> RET2{"Reteste aprovado?"}
    RET2 -->|"Não"| ER
    RET2 -->|"Sim"| RET3["2. Azure API: Atualiza QA com novas evidências e histórico"]
    RET3 --> Decisao

    %% CAMINHO MELHORIA
    Select -->|"/melhoria <ID>"| MEL["<b>/melhoria &lt;ID&gt;</b> (Análise Técnica Independente)"]
    MEL --> MEL1["1. Avalia clean code, performance e arquitetura"]
    MEL1 --> MEL2["2. Apresenta sugestões exclusivamente no chat para Victor<br/><i>(Não mexe em board, não cria bugs, não aciona Teams)</i>"]

    %% CAMINHO APROVADO (QA -> PRE-PROD)
    Decisao -->|"Aprovado em QA"| AP["<b>/aprovado &lt;ID&gt;</b> (Exclusivo para tarefas em QA)"]
    Select -->|"/aprovado <ID>"| AP
    AP --> AP1["1. Valida atendimento de 100% dos critérios"]
    AP1 --> AP2["2. Azure API: Publica mensagem oficial com @Dev"]
    AP2 --> AP3["3. Azure API: Move tarefa da coluna QA para 'Pre-Prod'<br/><i>(Dev original rigorosamente preservado)</i>"]
    AP3 --> AP4["4. Azure API: Card Quality Activity PERMANECE em 'In Progress'"]
    AP4 --> AP5["5. Teams (Browser): Posta no canal '11. Solicitação de Versões'<br/>• Assunto: 'PR para Pre-Prod'<br/>• Mensagem: &lt;ID&gt; - &lt;Título&gt; + @Dev"]
    AP5 --> PreProdDeploy["Dev abre PR e realiza deploy em Pre-Prod"]
    PreProdDeploy --> FIN_WAIT["Demanda disponível para teste em Pre-Prod"]

    %% CAMINHO FINALIZADO (PRE-PROD -> PRODUÇÃO)
    Decisao -->|"Aprovado em Pre-Prod"| FIN["<b>/finalizado &lt;ID&gt;</b> (Exclusivo para tarefas em Pre-Prod)"]
    Select -->|"/finalizado <ID>"| FIN
    FIN --> FIN1["1. Valida atendimento de 100% dos critérios em Pre-Prod"]
    FIN1 --> FIN2["2. Azure API: Publica mensagem solicitando PR para Main"]
    FIN2 --> FIN3["3. Azure API: Move tarefa da coluna Pre-Prod para 'Finalizado'<br/><i>(Dev original rigorosamente preservado)</i>"]
    FIN3 --> FIN4["4. Azure API: Mover card Quality Activity para 'Done'<br/><i>(Ciclo oficial de QA encerrado)</i>"]
    FIN4 --> FIN5["5. Teams (Browser): Posta no canal '11. Solicitação de Versões'<br/>• Assunto: 'PR para MAIN'<br/>• Mensagem: &lt;ID&gt; - &lt;Título&gt; + @Dev"]
    FIN5 --> DoneEnd(["Demanda 100% Concluída"])
```

---

## ⚡ Comandos Slash Disponíveis

| Comando | Ambiente Alvo | O que faz | Move Coluna? | Teams? |
|---|---|---|:---:|:---:|
| **`/analise <ID>`** | **QA** (ou Pre-Prod se Hotfix) | Executa de ponta a ponta: investiga código, cria QA, roda testes no ERP e anexa evidências no Azure. | ❌ **NUNCA** | ❌ Não |
| **`/aprovado <ID>`** | **Exclusivo para QA** | Valida aprovação em QA, move card para **Pre-Prod** e avisa Teams com `PR para Pre-Prod`. | ✅ Move para **Pre-Prod** | ✅ `PR para Pre-Prod` |
| **`/finalizado <ID>`** | **Exclusivo para Pre-Prod** | Valida aprovação em Pre-Prod, move card para **Finalizado**, fecha QA como `Done` e avisa Teams com `PR para MAIN`. | ✅ Move para **Finalizado** | ✅ `PR para MAIN` |
| **`/erro <ID>`** | **QA** ou **Pre-Prod** | Abre Bugs para o desenvolvedor, apresenta sugestão cirúrgica de correção e move card para **Correção**. | ✅ Move para **Correção** | ❌ Não |
| **`/reteste <ID>`** | Tarefas que voltaram de correção | Revalida no ERP estritamente os pontos que haviam reprovado e atualiza histórico. | ❌ Não | ❌ Não |
| **`/melhoria <ID>`** | Qualquer tarefa | Realiza análise técnica de clean code, duplicidade e manutenibilidade sem impactar o board. | ❌ Não | ❌ Não |

---

## 🚦 Regras Rígidas de Colunas e Ambientes

1. **Autonomia do `/analise`:** O comando `/analise` atua autonomamente do código até o upload da documentação no Azure DevOps. Ele **nunca** move a coluna do card da tarefa principal. A mudança de coluna pertence aos comandos de decisão (`/aprovado`, `/finalizado`, `/erro`).
2. **Ambiente QA:**
   - Deu certo $\rightarrow$ `/aprovado` (Move para `Pre-Prod`, QA permanece em `In Progress`, Teams: `PR para Pre-Prod`).
   - Deu errado $\rightarrow$ `/erro` (Move para `Correção`, abre Bugs para o Dev).
3. **Ambiente Pre-Prod:**
   - Deu certo $\rightarrow$ `/finalizado` (Move para `Finalizado`, QA move para `Done`, Teams: `PR para MAIN`).
   - Deu errado $\rightarrow$ `/erro` (Move para `Correção`, abre Bugs para o Dev).
4. **Preservação do Desenvolvedor:** Em qualquer alteração de estado ou coluna no Azure DevOps, o desenvolvedor original da tarefa deve ser rigorosamente mantido como `AssignedTo`.

---

## 📁 Estrutura do Projeto

```text
Skill-Victor/
├── .agents/
│   └── skills/                 # Definições modulares das skills
│       ├── skill-victor/       # Skill raiz orquestradora
│       ├── analise/            # Implementação do comando /analise
│       ├── aprovado/           # Implementação do comando /aprovado
│       ├── finalizado/         # Implementação do comando /finalizado
│       ├── erro/               # Implementação do comando /erro
│       ├── reteste/            # Implementação do comando /reteste
│       ├── melhoria/           # Implementação do comando /melhoria
│       └── izzyway-qa/         # Diretrizes operacionais e referências
├── commands/                   # Guias detalhados de cada comando slash
│   ├── analise.md
│   ├── aprovado.md
│   ├── erro.md
│   ├── finalizado.md
│   ├── melhoria.md
│   └── reteste.md
├── integrations/               # Integrações de ambientes (QA, Pre-Prod, PDV)
├── references/                 # Manuais, catálogo de atalhos F2 e submenus
│   ├── catalogo-submenus.md
│   ├── casos-de-teste-csv.md
│   ├── execucao-browser-qa.md
│   ├── quality-activity.md
│   └── modelo-bug.md
├── rules/                      # Regras de operação e qualidade
│   └── operacao.md
├── scripts/                    # Scripts PowerShell para automação
│   └── AzureDevOps.psm1        # Módulo oficial da REST API do Azure DevOps
├── templates/                  # Modelos oficiais de documentos e mensagens
│   ├── quality-activity.md
│   ├── bug.md
│   ├── mensagens.md
│   └── relatorio-execucao.md
├── .env.example                # Exemplo de configuração de variáveis
├── .gitignore                  # Bloqueio de arquivos sensíveis e temporários
├── FLUXO.md                    # Detalhamento do fluxo e diagramas
├── README.md                   # Documentação oficial
└── SKILL.md                    # Definição técnica da Skill
```

---

## ⚙️ Guia de Configuração e Instalação

### 1. Clonar o Repositório
```bash
git clone https://github.com/QA-VictorValente/Skill-Victor.git
```

### 2. Configurar o PAT do Azure DevOps
Gere um Personal Access Token (PAT) no Azure DevOps com escopo de **Work Items (Read & Write)**.

Configure a variável de ambiente no seu sistema ou copie o arquivo de exemplo:
```powershell
cp .env.example .env
```
Edite o arquivo `.env`:
```env
AZURE_DEVOPS_PAT=coloque_aqui_seu_pat_do_azure_devops
```
Ou defina diretamente na sua sessão do PowerShell:
```powershell
$env:AZURE_DEVOPS_PAT = "seu_pat_aqui"
```

---

## 🔒 Segurança e Sanitização
Este repositório foi construído seguindo as melhores práticas de segurança da informação:
- **Nenhum Personal Access Token (PAT) ou segredo pessoal está embutido no código.**
- **Nenhuma senha pessoal de testes é versionada.**
- Arquivos temporários de evidências (`evidencias_*`), logs e tokens estão bloqueados pelo `.gitignore`.
- As URLs e endpoints públicos da organização são parametrizados para uso institucional seguro.

---

**Mantenedor:** Victor Souza (QA Sênior)  
**Organização:** IzzyWay Tecnologia  
**Versão:** 2.0.0
