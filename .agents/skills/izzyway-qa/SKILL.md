---
name: izzyway-qa
description: >-
  Guia especializado e fluxo operacional de Engenharia de Qualidade (QA) para o ERP IzzyWay.
  Ative esta skill sempre que o analista de QA solicitar: análise de tickets, branches ou PRs,
  elaboração de QUALITY ACTIVITY no Azure DevOps com navegação imediata (F2 e submenus oficiais),
  matrizes de regressão e de evidências, geração de Test Cases em 16 colunas com CSV automático,
  execução automatizada e autônoma de testes no navegador (agent-browser) cobrindo todos os cenários,
  abertura padronizada de Bugs com diagnóstico preliminar e mensagens finais de aprovação/reprovação.
---

# 🛡️ Guia Oficial de Qualidade de Software (QA) — ERP IzzyWay

Esta skill consolida o fluxo de trabalho de Engenharia de Qualidade para o ERP IzzyWay. A base de conhecimento é dividida modularmente por responsabilidades na pasta `references/`:

* 🗺️ **[Catálogo de Submenus e Rotas](references/catalogo-submenus.md):** Mapeamento oficial de todos os 19 módulos, telas e submenus para rotas do F2 e Menu Tradicional.
* 📋 **[Quality Activity](references/quality-activity.md):** Estrutura e regras de exportação da atividade de qualidade para o Azure DevOps.
* 📊 **[Casos de Teste (CSV Test Plans)](references/casos-de-teste-csv.md):** Especificação das 16 colunas oficiais para importação direta na Suite do Azure DevOps.
* 🌐 **[Execução Automatizada no Navegador (agent-browser)](references/execucao-browser-qa.md):** Procedimento operacional padrão para a IA executar testes no ERP Web, validar todos os cenários e reportar erros automaticamente.
* 💬 **[Mensagens para Desenvolvedores](references/mensagens-desenvolvedor.md):** Formatos oficiais das mensagens de homologação aprovada e de falha com diagnóstico preliminar.
* 🐛 **[Modelo do BUG](references/modelo-bug.md):** Estrutura padronizada e ordem exata dos campos do card de Bug no Azure DevOps.
* 🖼️ **[Recursos Visuais & Imagens Explicativas](references/recursos-visuais.md):** Diretrizes para comparativos visuais (Antes vs Depois), diagramas didáticos e assets do sistema.

---

## 1. 🚨 Regras Invioláveis de Segurança e Sandbox para QA

1. **Política de Dados & Sandbox:** Os ambientes de QA (`https://qa.izzyway.com.br/`) e Pré-Prod conectam a bases de dados espelhadas com clientes reais.
   * **NUNCA altere cadastros, encerre caixas ou emita notas/cupons fiscais em empresas de clientes reais.**
   * Use **SEMPRE empresas de sandbox/teste** internas (ex: empresas com nome 'Teste', 'Sandbox' ou IDs pré-acordados).
   * **Isolamento Financeiro/Caixa:** Ao testar rotinas financeiras ou de frente de caixa, realize abertura com operador exclusivo de QA e confira se a conta bancária/caixa não pertence a uma conta de produção ativa.
2. **RabbitMQ / Mensageria:**
   * No `Web.config`, mantenha sempre: `<add key="rabbitSincronizacaoAutomaticaHabilitado" value="false" />`.
   * **NUNCA** abra o `Sincronizador.exe` apontando para o banco `PDV` de um cliente real (evita roubar mensagens de filas ativas da loja).
3. **Bancos Reais para Simulação:**
   * Banco ERP: solicitar à Infra (restaurado no servidor físico do escritório).
   * Banco PDV: solicitar ao Suporte (extraído remotamente da loja física).
   * Rodar sempre os scripts de liberação de máquinas e senhas (`docs/SCRIPTS_TESTES_BANCO_CLIENTE.md`).

---

## 2. 🔄 Fluxo Operacional de Interação com o QA

### 🔹 COMANDO PADRÃO: O Analista envia: `"Analise <número do item>"`
*(Fluxo completo automatizado de ponta a ponta: Investigação do Código + Geração de Artefatos + Execução Autônoma no Navegador + Reporte de Erros ou Fechamento)*

Ao receber o comando `"Analise <número do item>"`, o assistente executa o ciclo completo automaticamente:

#### PARTE 1: Investigação Técnica & Documentação
1. **Investigação do Repositório:** Analisa commits, diffs, views, controllers, migrations SQL e regras de negócio.
2. **Apresentação Visual no Chat:**
   * ⚠️ **Status de Migrations (Flyway):** Verificação de scripts em `Sql/migrations/` e query de Sanity Check.
   * 🔍 **Identificação da Demanda e Camadas Afetadas:** Ticket, Título, Branch, Commit, Autor/Dev (`@Nome Dev`) e camadas.
   * 🛡️ **Matriz de Risco de Regressão (Impact Matrix):** Tabela mapeando rotinas correlatas a verificar.
   * 📋 **Quality Activity:** Bloco de texto no padrão oficial pronto para copiar no Azure DevOps.
   * 📊 **Casos de Teste (CSV):** Geração dos Casos de Teste cobrindo cenários positivos, negativos, limites e regressão.
   * 🖼️ **Recurso Visual Explicativo (Bem Mastigado):** Diagrama didático ou comparativo visual da mudança.
3. **Arquivos Gerados na Raiz:**
   * `QUALITY_ACTIVITY_<Ticket>.txt` (conforme [Quality Activity](references/quality-activity.md)).
   * `TC_<Modulo>_<Ticket>_<Data>.csv` (conforme [Casos de Teste CSV](references/casos-de-teste-csv.md)).

#### PARTE 2: Execução Autônoma no Navegador com `agent-browser`
Logo após gerar a documentação, o assistente abre o navegador e executa os testes na prática ([Execução Automatizada no Navegador](references/execucao-browser-qa.md)):
1. **Abertura e Validação de Sandbox:**
   * Inicia sessão isolada (`$env:AGENT_BROWSER_SESSION = "qa-<ticket>"`).
   * **Roteamento de Ambiente por Tipo de Demanda:** Se a task for do tipo **Hotfix**, acessa diretamente o ambiente de **Pre-Prod** (`https://preprod.izzyway.com.br/`). Para as demais tarefas, o primeiro teste deve ser realizado no ambiente de **QA** (`https://qa.izzyway.com.br/`).
   * Valida imediatamente se a empresa ativa é de **Sandbox/Teste**.
2. **Navegação Imediata:**
   * Abre a tela usando o atalho **F2** (`agent-browser press F2`) ou menu oficial ([Catálogo de Submenus e Rotas](references/catalogo-submenus.md)).
3. **Execução de TODOS os Cenários:**
   * Executa os passos de cada caso de teste planejado (positivos, negativos, regras de validação e limites).
   * Usa snapshot compacto (`agent-browser snapshot -i`) para interagir com rapidez e baixo consumo de tokens.
   * Captura screenshot de evidência a cada validação importante (`agent-browser screenshot`).
   * Monitora ativamente erros de console e exceções de tela (`agent-browser errors`, `agent-browser console`).

#### PARTE 3: Resultado & Fechamento Automático

* ⛔ **Se houver qualquer falha ou erro (exceção 500, botão travado, cálculo errado ou regra não validada):**
  1. Tira print da tela do erro (`BUG_<Ticket>_<Cenario>.png`).
  2. Coleta o log com `agent-browser errors`.
  3. Gera na raiz o arquivo oficial `BUG_<Ticket>.txt` com o **Diagnóstico Técnico Preliminar** (arquivo, linha, causa raiz provável) conforme o [Modelo do BUG](references/modelo-bug.md).
  4. Exibe no chat o card do BUG e a mensagem pronta para envio ao desenvolvedor ([Mensagens para Desenvolvedores](references/mensagens-desenvolvedor.md)).
  5. Encerra o navegador com `agent-browser close`.

* ✅ **Se todos os testes passarem com sucesso:**
  1. Apresenta a tabela consolidada com o resultado de cada caso de teste e link das evidências.
  2. Deixa pronta a mensagem oficial de aprovação para o desenvolvedor ([Mensagens para Desenvolvedores](references/mensagens-desenvolvedor.md)).
  3. Encerra o navegador com `agent-browser close`.

---

> 💡 **Nota de Flexibilidade:** Se em algum momento o analista desejar **apenas a análise e a documentação** (sem abrir o navegador), basta solicitar: `"Apenas analise <número>"` ou `"Analise sem testar no browser <número>"`.
