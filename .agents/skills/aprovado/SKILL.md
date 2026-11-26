---
name: aprovado
description: >-
  Executa a etapa /Aprovado da Skill Victor no ERP IzzyWay sob modo supervisionado. Valida critérios, apresenta
  mensagem oficial, aguarda autorização antes de publicar e solicita autorização antes de mover o card para Pre-Prod.
  Uso: /aprovado <ID>
---

# /Aprovado [ID] — Fluxo Supervisionado (Ambiente QA -> Pre-Prod)

Este comando é de **uso exclusivo para tarefas que estão no ambiente de QA**. Ao dar certo: homologa a tarefa em QA e a encaminha para Pre-Prod mediante autorização estrita.

1. **Verificação de Ambiente e Critérios:** Confirme que a tarefa está no ambiente de **QA**, que todos os critérios de aceite foram atendidos e que não existem defeitos pendentes.
2. **Mensagem de Aprovação:** Apresente a mensagem oficial de aprovação com solicitação de **PR para Pre-Prod** e menção ao desenvolvedor (`@[Dev]`). **Aguarde autorização explícita de Victor antes de publicar**.
3. **Publicação no Azure DevOps:** Após aprovação, publique o comentário na tarefa via Azure DevOps REST API.
4. **Solicitação de Movimentação:** **Solicite autorização de Victor antes de mover a tarefa para Pre-Prod**.
5. **Movimentação do Card (QA -> Pre-Prod):** Após autorização, mova a tarefa para a coluna **Pre-Prod** no Azure DevOps via REST API, **preservando o responsável original da tarefa**.
6. **Estado da Quality Activity:** O card da Quality Activity **DEVE PERMANECER em `In Progress`** durante o fluxo de QA para Pre-Prod (não mover para Done nesta etapa).
7. **Notificação no Microsoft Teams:**
   - Acesse o canal **Desenvolvimento - Solicitações de Versões**.
   - Assunto: `PR para Pre-Prod`
   - Mensagem:
     `[ID da task] - [Título do Ticket]`
     `@[Desenvolvedor responsável]`
8. **Confirmação:** Confirme visualmente a postagem no Teams.

Encerre no formato padrão:
**Etapa atual:** [Nome da etapa]  
**O que foi realizado:** [Resumo]  
**Resultados:** [Resultados reais]  
**Evidências:** [Screenshots/Confirmação de Movimentação]  
**Próxima etapa:** Validação no ambiente de Pre-Prod  
**Status:** Aguardando aprovação de Victor.
