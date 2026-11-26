# /Finalizado [ID] — Fluxo Supervisionado

Este comando finaliza o ciclo de QA da tarefa em Pre-Prod mediante autorização explícita.

1. **Verificação de Pre-Prod:** Confirme que a tarefa está na coluna Pre-Prod e que a validação nesse ambiente foi realizada com sucesso.
2. **Evidências:** Apresente as evidências coletadas em Pre-Prod e **aguarde aprovação de Victor.**
3. **Comentário de PR:** Prepare o comentário oficial solicitando PR para a branch `main` ("Favor realizar o PR para a Main. Tarefa finalizada pelo QA."). **Aguarde autorização antes de publicar.**
4. **Publicação no Azure DevOps:** Após aprovação, publique o comentário via browser.
5. **Solicitação de Movimentação:** **Solicite autorização de Victor antes de mover a tarefa para Finalizado**.
6. **Movimentação do Card:** Após autorização, mova a tarefa para a coluna **Finalizado** no board do Azure DevOps pelo browser, **preservando o responsável original**.
7. **Confirmação:** Confirme visualmente o encerramento do ciclo.

Encerre no formato padrão:
**Etapa atual:** [Nome da etapa]  
**O que foi realizado:** [Resumo]  
**Resultados:** [Resultados reais]  
**Evidências:** [Screenshots/Confirmação de Movimentação]  
**Próxima etapa:** Ciclo de QA encerrado; aguardando PR do time  
**Status:** Concluído com autorização de Victor.
