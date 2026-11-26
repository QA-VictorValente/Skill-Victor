# 🌐 Guia de Execução Automatizada no Navegador (agent-browser) para QA

Este guia estabelece o procedimento operacional padrão para a IA executar autonomamente os testes no ERP IzzyWay Web (`https://qa.izzyway.com.br/`) utilizando a ferramenta **agent-browser**.

---

## 1. 🛡️ Protocolo Obrigatório de Inicialização e Sandbox

1. **Sessão Isolada:**
   * Sempre inicie com uma sessão identificada pelo ticket para evitar conflito com outros processos:
     ```powershell
     $env:AGENT_BROWSER_SESSION = "qa-<ticket>"
     ```
2. **Ambiente e Credenciais Oficiais de QA:**
   * **URL:** `https://qa.izzyway.com.br/Account/Login`
   * **Usuário:** `<SEU_EMAIL_DE_QA>` (ex: definido na variável `$env:IZZYWAY_QA_USER`)
   * **Senha:** `<SUA_SENHA_DE_QA>` (ex: definido na variável `$env:IZZYWAY_QA_PASS`)
   * **Fluxo de Login Automatizado (PowerShell):**
     ```powershell
     agent-browser open https://qa.izzyway.com.br/Account/Login
     agent-browser snapshot -i
     # Preencher credenciais (usar sempre aspas simples nos @refs no PowerShell: '@eN')
     agent-browser fill '@e4' $env:IZZYWAY_QA_USER
     agent-browser fill '@e5' $env:IZZYWAY_QA_PASS
     agent-browser click '@e3'
     agent-browser wait 4000
     ```
3. **Validação Estrita de Sandbox (REGRA INVIOLÁVEL):**
   * Ao logar, confira imediatamente a empresa selecionada.
   * **NUNCA altere dados, encerre caixas ou emita documentos fiscais em empresas de clientes reais.**
   * A empresa ativa DEVE ser de teste (ex: contendo "Teste", "Sandbox", "Homologação" ou ID interno de QA).

---

## 2. 🧭 Navegação até a Tela em Teste

Utilize as rotas oficiais mapeadas no [`catalogo-submenus.md`](catalogo-submenus.md):

### Opção A: Atalho Rápido F2 (Preferencial)
```bash
agent-browser press F2
agent-browser wait 500
agent-browser snapshot -i
agent-browser fill @eRef "[Nome Exato da Tela no F2]"
agent-browser press Enter
agent-browser wait 1500
```

### Opção B: Menu Tradicional (Lateral / Superior)
```bash
agent-browser snapshot -i
# Localizar o módulo (ex: Compras, Financeiro, Estoque)
agent-browser click @eModulo
agent-browser snapshot -i
# Localizar e clicar no submenu e na tela
agent-browser click @eTela
agent-browser wait 1500
```

---

## 3. 🧪 Ciclo de Execução dos Cenários de Teste

Para **CADA caso de teste** definido no planejamento da Quality Activity e no arquivo CSV:

### Fluxo por Cenário:
1. **Identificar os elementos interativos:**
   ```bash
   agent-browser snapshot -i
   ```
2. **Preencher dados e acionar ações (conforme regras de negócio):**
   ```bash
   agent-browser fill @eCampo "Valor de teste"
   agent-browser select @eSelect "Opção"
   agent-browser click @eBotaoSalvar
   agent-browser wait 1000
   ```
3. **Verificar retorno da interface:**
   * Verificar mensagens de toast, alertas modais ou atualização de status na grid.
   * Checar logs do console e requisições de rede:
     ```bash
     agent-browser errors
     agent-browser console
     ```
4. **Capturar Evidência Visual:**
   * Salvar screenshot demonstrando o sucesso ou a ação realizada:
     ```bash
     agent-browser screenshot "evidencia_<ticket>_<cenario>.png"
     ```

---

## 4. 🚨 Detecção, Tratamento e Reporte de Erros

Se em qualquer cenário ocorrer uma divergência ou falha:
* ❌ Erro de JavaScript ou exceção de tela (ex: erro 500, tela amarela, mensagem de crash).
* ❌ Botão travado / loader infinito após o clique.
* ❌ Validação de campo não disparada (ex: aceitou valor inválido em cenário negativo).
* ❌ Cálculo incorreto, total divergente ou registro não gravado no banco/grid.

### Procedimento Imediato em Caso de Erro:
1. **Captura da Evidência da Falha:**
   ```bash
   agent-browser screenshot "BUG_<ticket>_<cenario>.png"
   agent-browser errors
   ```
2. **Coleta de Informações Técnicas:**
   * Copie o erro exato do console ou a mensagem exibida na tela.
   * Identifique o arquivo/componente alterado nos commits que originou o erro.
3. **Geração do Arquivo de Bug Oficial:**
   * Crie automaticamente na raiz o arquivo `BUG_<Ticket>.txt` seguindo rigorosamente a estrutura de [`modelo-bug.md`](modelo-bug.md):
     * Título padronizado.
     * Passo a passo exato reproduzido no navegador.
     * Local (URL, Módulo, Tela, F2).
     * Comportamento observado vs Comportamento esperado.
     * Diagnóstico Técnico Preliminar apontando arquivos, componentes ou queries suspeitas.
4. **Alerta no Chat:**
   * Exibir o card do BUG formatado e a mensagem pronta para envio ao desenvolvedor.

---

## 5. 📊 Relatório Final de Execução e Fechamento

Ao concluir todos os cenários:

1. **Apresentar Tabela Consolidada no Chat:**

| ID Caso | Cenário / Descrição | Tipo | Resultado | Evidência |
| :--- | :--- | :--- | :--- | :--- |
| CT-01 | Cadastro com dados válidos | Positivo | ✅ Passou | `evidencia_123_ct01.png` |
| CT-02 | Validação de campo obrigatório | Negativo | ✅ Passou | `evidencia_123_ct02.png` |
| CT-03 | Limite de caracteres atingido | Limítrofe | ❌ Falhou | `BUG_123_ct03.png` |

2. **Ação Conclusiva:**
   * Se **todos passaram:** Notificar aprovação e exibir a mensagem pré-pronta para o desenvolvedor conforme [`mensagens-desenvolvedor.md`](mensagens-desenvolvedor.md).
   * Se **houve falha:** Destacar o card de Bug gerado (`BUG_<Ticket>.txt`) e a mensagem de reprovação para o desenvolvedor.
3. **Encerrar Navegador:**
   ```bash
   agent-browser close
   ```
