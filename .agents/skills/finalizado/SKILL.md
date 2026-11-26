---
name: finalizado
description: >-
  Executa a etapa /Finalizado da Skill Victor no ERP IzzyWay sob modo supervisionado. Valida em Pre-Prod,
  apresenta evidências, aguarda autorização antes de solicitar PR para Main e solicita autorização antes
  de mover o card para Finalizado. Uso: /finalizado <ID>
---

# /Finalizado [ID] — Fluxo Supervisionado (Ambiente Pre-Prod -> Finalizado)

Este comando é de **uso exclusivo para tarefas que estão no ambiente de Pre-Prod**. Ao dar certo: finaliza o ciclo de QA da tarefa em Pre-Prod e a encaminha para Produção mediante autorização explícita.

1. **Verificação de Ambiente e Pre-Prod:** Confirme que a tarefa está na coluna **Pre-Prod** e que a validação nesse ambiente foi realizada com 100% de sucesso.
2. **Evidências:** Apresente as evidências coletadas em Pre-Prod e **aguarde aprovação de Victor.**
3. **Comentário de PR:** Prepare o comentário oficial solicitando PR para a branch `main` ("Favor realizar o PR para a Main. Tarefa finalizada pelo QA.") mencionando o desenvolvedor (`@[Dev]`). **Aguarde autorização antes de publicar.**
4. **Publicação no Azure DevOps:** Após aprovação, publique o comentário via Azure DevOps REST API.
5. **Solicitação de Movimentação:** **Solicite autorização de Victor antes de mover a tarefa para Finalizado**.
6. **Movimentação do Card (Pre-Prod -> Finalizado):** Após autorização, mova a tarefa para a coluna **Finalizado** no Azure DevOps via REST API, **preservando o responsável original**.
7. **Encerramento da Quality Activity:** Mova o card da **Quality Activity para `Done`** via Azure DevOps REST API (concluindo oficialmente o ciclo de QA da demanda).
8. **Notificação no Microsoft Teams:**
   - Acesse o canal **Desenvolvimento - Solicitações de Versões**.
   - Assunto: `PR para MAIN`
   - Mensagem:
     `[ID da task] - [Título do Ticket]`
     `@[Desenvolvedor responsável]`
9. **Confirmação:** Confirme visualmente a postagem no Teams.

Encerre no formato padrão:
**Etapa atual:** [Nome da etapa]  
**O que foi realizado:** [Resumo]  
**Resultados:** [Resultados reais]  
**Evidências:** [Screenshots/Confirmação de Movimentação]  
**Próxima etapa:** Ciclo de QA encerrado; aguardando PR do time  
**Status:** Concluído com autorização de Victor.
