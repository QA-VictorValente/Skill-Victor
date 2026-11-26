# 🐛 Formato Oficial do Card de BUG (Azure DevOps)

Acionado quando a homologação falhar (Cenário Negativo). Deve ser salvo automaticamente na raiz como `BUG_<Ticket>.txt` e exibido no chat.

---

## 📝 1. MODELO CLÁSSICO (PARA PESSOA / DESENVOLVEDOR HUMANO)
*Acionado quando o analista indicar que a demanda será corrigida por uma pessoa/dev.*

```text
Título:
`[Módulo - Funcionalidade] - #ID - Descrição curta do problema`

Passo a Passo de Reprodução:
1. [Primeira ação]
2. [Segunda ação]
3. [Ação subsequente]
4. [Ação que evidencia o erro]

Local:
(https://qa.izzyway.com.br/)
ERP Web - Módulo [Módulo] > [Submenu] > [Tela] (F2: '[Nome da Tela]')

Ajuste:
[Descrição resumida e direta do que precisa ser corrigido]

Pré-Condições:
[Condição prévia 1]
[Condição prévia 2]

Comportamento Observado (Resultado Obtido):
[Descreva exatamente o que ocorreu de incorreto durante o teste]

Comportamento Esperado:
[Descreva o que deveria acontecer de acordo com as regras de negócio]

Diagnóstico Técnico Preliminar (Causa Provável):
[Hipótese técnica no front-end / back-end / banco / relatório]
[Arquivo e linha ou componente suspeito]

Evidências:
```

---

## 🤖 2. MODELO CONSOLIDADO PARA IA (BLOCO ÚNICO PRONTO PARA COPIAR E COLAR)
*Acionado quando o analista indicar que a demanda será corrigida por uma IA.*
*Sem testes automatizados. Focado em diagnóstico exato e script de ajuste drop-in.*

````markdown
Título:
`[Módulo - Funcionalidade] - #ID - Descrição curta do problema`

Local:
(https://qa.izzyway.com.br/)
ERP Web - Módulo [Módulo] > [Submenu] > [Tela] (F2: '[Nome da Tela]')

Ajuste:
[Descrição resumida e direta do que precisa ser corrigido]

Pré-Condições:
1. [Condição 1]
2. [Condição 2]

Passo a Passo de Reprodução:
1. [Primeira ação]
2. [Segunda ação]
3. [Ação subsequente]
4. [Ação que evidencia o erro]

Comportamento Observado (Resultado Obtido):
[Descreva exatamente o que aconteceu de incorreto]

Comportamento Esperado:
[Descreva o que deveria acontecer]

================================================================================
📍 ONDE ESTÁ O ERRO (DIAGNÓSTICO TÉCNICO PARA A IA)
================================================================================
- Arquivo: [Caminho/Do/Arquivo.cs | .js | .sql]
- Método / Função: [NomeDoMetodo] (Linhas ~[LinhaInicio] a ~[LinhaFim])
- Causa Raiz Mecânica:
  [Explicação exata de por que o código atual falhou]
- Comportamento Esperado:
  [O que a regra de negócio exige que seja retornado ou executado]

================================================================================
💻 SCRIPT DE AJUSTE PARA A IA (DROP-IN / ANTES VS DEPOIS)
================================================================================

1. No método [NomeDoMetodo] (Substituir nas Linhas ~[Linhas]):

--- ANTES (COM ERRO):
[Trecho de código atual que está quebrando]

--- DEPOIS (CORRIGIDO):
[Trecho de código corrigido pronto para substituição direta]

================================================================================
🛡️ GUARDRAILS (O QUE NÃO QUEBRAR)
================================================================================
- [Outras chamadas ou métodos dependentes que não podem sofrer regressão]
- [Regras de compatibilidade ou fallbacks obrigatórios]

Evidências:

````

### ⚠️ Regras Obrigatórias do Card de Bug:
* **Ordem rigorosa dos campos:** Seguir fielmente a sequência acima: Título -> Passo a Passo de Reprodução -> Local -> Ajuste -> Pré-Condições -> Comportamento Observado -> Comportamento Esperado -> Diagnóstico Técnico Preliminar -> Evidências.
* **Diagnóstico Técnico Preliminar:** Conter a hipótese técnica investigada (arquivo, componente, query SQL, parâmetro de relatório ou regra violada).
* **Evidências:** Manter a linha vazia logo abaixo de `Evidências:` para que o analista anexe as imagens no Azure DevOps.
