# 📊 Formato Oficial dos Casos de Teste (Exclusivo Arquivo CSV)

Para os casos de teste, gera-se **exclusivamente um arquivo CSV na raiz** para exportação/importação direta na Suite do Azure DevOps Test Plans.

---

## 📁 Padrão de Nomenclatura do Arquivo

* **Caminho:** `TC_<Modulo>_<Ticket>_<Data>.csv` (na raiz do workspace).
* **Exemplo:** `TC_Movimentacao_1428_20261005.csv`

---

## 📋 Estrutura das 16 Colunas Oficiais do Azure DevOps

O arquivo `.csv` deve conter rigorosamente os 16 campos no cabeçalho:

```text
ID,Work Item Type,Title,Test Step,Step Action,Step Expected,Area Path,Iteration Path,Caminho no Sistema,Priority,State,Automation Status,Assigned To,Tags,Suite / Classificação,Description
```

### 🔹 Mapeamento e Regras dos Campos:
1. **ID:** Em branco (para novas criações automáticas no Azure DevOps).
2. **Work Item Type:** `Test Case`.
3. **Title:** Nome claro do caso de teste (ex.: `TC01 - Emissão padrão sem filtro de Operação (Todos)`).
4. **Test Step:** Número sequencial do passo dentro do caso de teste (`1`, `2`, `3`...).
5. **Step Action:** Ação que o testador deve realizar (sem pontuação estranha ou quebras corrompidas).
6. **Step Expected:** Comportamento esperado da aplicação após a ação.
7. **Area Path:** Caminho da área do Azure (ex.: `ERP\Movimentacao`, `ERP\Financeiro`).
8. **Iteration Path:** Sprint atual (ex.: `ERP\Sprint Atual`).
9. **Caminho no Sistema:** Rota no ERP (ex.: `Movimentação > Relatórios > Compras > Curva ABC`).
10. **Priority:** Prioridade numérica (`1` para Alta, `2` para Média, `3` para Baixa).
11. **State:** `Design`.
12. **Automation Status:** `Not Automated`.
13. **Assigned To:** Em branco ou usuário de QA.
14. **Tags:** Tags separadas por ponto e vírgula (ex.: `<Ticket>;<Modulo>;<Funcionalidade>`).
15. **Suite / Classificação:** `Funcional` ou `Regressão`.
16. **Description:** Descrição resumida do objetivo do caso de teste.
