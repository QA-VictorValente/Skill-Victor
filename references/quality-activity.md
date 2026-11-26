# 📋 Formato Oficial de Exportação da QUALITY ACTIVITY

## ⚡ Regra de Ouro de Navegação Imediata (F2 & Submenus no ERP Web)

1. **IDENTIFICAÇÃO IMEDIATA DA TELA NO CÓDIGO:**
   * Inspecione commits e arquivos alterados (`Areas/<Modulo>/Views/<Controller>`, `Web/Controllers`, `Repository` ou tabelas SQL).
   * Identifique DE IMEDIATO qual é a tela exata de trabalho do sistema (ex: *Dispositivo*, *Acerto/Ajuste de Estoque*, *Contas a Pagar*, *Compras*, etc.).
   * **É EXPRESSAMENTE PROIBIDO deixar placeholders genéricos** como `[Nome da Tela]` ou `[Menu Principal > Módulo > Tela]`.

---

## 📝 Formato de Exportação (Arquivo `QUALITY_ACTIVITY_<Ticket>.txt` e Bloco)

```text
Local:
https://qa.izzyway.com.br/
ERP Web - Módulo [Nome do Módulo]
Atalho Rápido F2: Pressionar F2 > Digitar '[Nome Exato no F2]' > Pressionar Enter
Menu Tradicional: Módulo [Módulo] > [Submenu] > [Tela]

[Melhoria: ou Ajuste:] [Descrição objetiva do que foi implementado ou corrigido em formato de informação.]

Cenário Anterior:
[Como funcionava antes da alteração, detalhando a dificuldade, limitação ou erro que ocorria.]

Cenário Atualizado:
[Como funciona agora após a implementação da melhoria ou correção.]

Passo a Passo:
Acessar a tela: Pressionar F2 > Digitar '[Nome Exato da Tela]' > Pressionar Enter (ou via Menu Tradicional: Módulo [Módulo] > [Submenu] > [Tela]).
[Passo subsequente de preenchimento ou seleção sem número]
[Ação de acionamento de botões e confirmações]
[Validação final do resultado obtido]

Critério de Aceitação:
[Critério objetivo 1]
[Critério objetivo 2]
```

### ⚠️ Regras Obrigatórias de Formatação:
* **Local:** URL em linha própria logo abaixo de `Local:`, e `Atalho Rápido F2:` sem o ícone de raio na frente.
* **Passo a Passo:** **Sem números** (sem 1., 2., 3., etc.) e com **quebra de linha simples contínua** (sem linhas em branco intermediárias entre os passos).
* **Critério de Aceitação:** Sem hífen ou traço, apenas os itens textuais limpos.
* **Sem Casos de Teste embutidos:** Os casos de teste não devem ser inseridos aqui, pois são gerados exclusivamente no arquivo CSV para o Test Plans.
* **Salvar na Raiz:** Salvar sempre como `QUALITY_ACTIVITY_<Ticket>.txt`.
