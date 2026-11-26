# 💬 Formato Oficial das Mensagens para o Desenvolvedor

---

## ✅ 1. CENÁRIO POSITIVO — PASSOU

Acionado quando o analista envia: `"Tarefa <número do ticket> passou"`

```text
Olá @,
A demanda Numero - Nome do ticket foi homologada com sucesso no ambiente de QA! ✅
- Cenários Validados:
[Cenário Validado 1]
[Cenário Validado 2]
[Cenário Validado 3]
[Teste de Regressão das rotinas irmãs]
Demanda 100% aprovada! 🚀
Parabéns pela entrega!
Solicitação: PR para PreProd 🚀
```

*(Nota: substituir `@` pelo `@Nome Dev` do desenvolvedor responsável e preencher os cenários validados de forma concisa).*

---

## ⛔ 2. CENÁRIO NEGATIVO — FALHOU

Acionado quando o analista envia: `"Tarefa <número do ticket> falhou, erro no caso de teste: <detalhes>"`

```text
Olá @,

A demanda Numero - Nome do ticket está falhando no caso de teste: [Caso de teste(s) que falhou]! ⛔

- Cenários Validados:
[Cenário que funcionou 1]
[Cenário que funcionou 2]

- Cenário com Erro:
[Caso de teste que falhou]: [Descrição detalhada do comportamento incorreto observado]

Diagnóstico Técnico Preliminar (Causa Provável):
[Causa provável no Front-end / Controller JS]
[Causa provável no Back-end / API / Repository C#]
[Causa provável no Banco de Dados / SQL / Procedure / Relatório Crystal Reports .rpt]

---
### 🤖 Diagnóstico & Script de Ajuste para IA:
> **Nota:** Copie e cole este bloco diretamente no chat com sua IA (Cursor, Copilot, ChatGPT, Antigravity) para aplicar o ajuste com precisão:

```markdown
**Demanda:** [Número] - [Nome do Ticket]
**Problema:** [Descrição exata da falha e do teste reprovado]

📍 **Onde está o erro:**
- Arquivo: `[Caminho/Do/Arquivo]`
- Método: `[NomeDoMetodo]` (Linhas ~[LinhaInicio] a ~[LinhaFim])
- Causa Raiz: [Detalhamento mecânico do erro]
- Comportamento Esperado: [Especificação clara do resultado exigido]

💻 **Script de Ajuste para a IA:**
- Trecho Atual com Erro:
```csharp / javascript / sql
[Código atual]
```
- Código Corrigido (Substituição Drop-in):
```csharp / javascript / sql
[Código de ajuste pronto para aplicar]
```

**Guardrails:** [Regras e funcionalidades correlatas que não podem ser alteradas]
```
---

Demanda aguardando ajustes antes da aprovação. 🛠️

Após a correção, a demanda deverá ser submetida novamente aos testes de QA.
```

### ⚠️ Regras Obrigatórias da Mensagem Negativa:
* Marcar o `@Nome Dev` do autor dos commits do ticket.
* Listar os cenários que funcionaram com sucesso e destacar claramente o cenário que apresentou erro.
* Incluir obrigatoriamente a seção **Diagnóstico Técnico Preliminar (Causa Provável)** com a análise investigativa realizada no código, repositório, banco ou relatório.
