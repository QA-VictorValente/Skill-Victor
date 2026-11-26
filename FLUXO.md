# Fluxo Operacional Oficial — Skill Victor v2.0 (Modo Supervisionado)

## 1. Visão Geral da Arquitetura
A **Skill Victor** opera com especialização clara de tecnologias e ferramentas:
- **Azure DevOps:** 100% via **REST API oficial** autenticada com PAT (operações instantâneas de consulta, criação de Quality Activity, comentários, upload de anexos e movimentação de colunas).
- **ERP Web (e PDV Desktop):** 100% via **Browser Visual** integrado para navegação funcional real e captura de evidências.
- **Microsoft Teams:** 100% via **Browser Visual** no canal oficial `Desenvolvimento > 11. Solicitação de Versões`.

---

## 2. Fluxograma Completo dos Comandos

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
    AN5 -->|"Hotfix ou Coluna Pre-Prod"| ENV_PP["Ambiente Pre-Prod Web<br/>(pre-prod.izzyway.com.br)"]
    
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

## 3. Matriz de Operação e Responsabilidades

| Comando | Ambiente de Aplicação | Escopo e Ação | Azure DevOps (REST API) | ERP Web (Browser Visual) | Microsoft Teams (Browser Visual) | Movimentação de Coluna | Card Quality Activity |
| :--- | :--- | :--- | :--- | :--- | :--- | :---: | :---: |
| **`/analise <ID>`** | **QA** ou **Pre-Prod** (se Hotfix) | Da análise do código até o fim da documentação e upload de evidências no Azure DevOps. | Cria/atualiza Quality Activity, anexa imagens PNG e publica relatório em Discussão. | Executa visualmente todos os casos de teste (TCs). | **Não aciona** | **NÃO MOVE COLUNA** (Permanece intacto) | Permanece em **`In Progress`** |
| **`/aprovado <ID>`** | **Exclusivo para tarefas em QA** | Homologa a demanda em QA e encaminha para Pre-Prod. | Publica aprovação e move a tarefa para **Pre-Prod** (preservando o Dev). | Não necessita (já testado). | **ACIONA O TEAMS:**<br/>Assunto: `PR para Pre-Prod`<br/>Msg: `<ID> - <Título>` + `@Dev` | Move de QA $\rightarrow$ **`Pre-Prod`** | **PERMANECE em `In Progress`** |
| **`/finalizado <ID>`** | **Exclusivo para tarefas em Pre-Prod** | Homologa a validação em Pre-Prod, encerra o ciclo de QA e solicita PR para Main. | Publica finalização, move a tarefa para **Finalizado** (preservando o Dev) e move QA para Done. | Não necessita (já testado). | **ACIONA O TEAMS:**<br/>Assunto: `PR para MAIN`<br/>Msg: `<ID> - <Título>` + `@Dev` | Move de Pre-Prod $\rightarrow$ **`Finalizado`** | **MOVE PARA `Done`** |
| **`/erro <ID>`** | Tarefas em **QA** ou **Pre-Prod** reprovadas | Cria bugs para o desenvolvedor e devolve a tarefa para ajuste. | Cria Bugs vinculados ao Dev, posta reprovação e move tarefa para **Correção**. | Captura telas de erro. | **Não aciona** | Move para **`Correção`** | Permanece em **`In Progress`** |
| **`/reteste <ID>`** | Tarefas que voltaram de **Correção** | Revalida estritamente os cenários que haviam reprovado. | Atualiza QA com histórico e novas evidências. | Reexecuta visualmente os TCs reprovados. | **Não aciona** | Não altera coluna | Permanece em **`In Progress`** |
| **`/melhoria <ID>`** | Qualquer tarefa (opcional) | Análise técnica independente de clean code e arquitetura. | Não altera. | Não interage. | **Não aciona** | Não altera coluna | Não altera estado |
