# /Aprovado [ID] — Fluxo Supervisionado

Este comando homologa a tarefa e a encaminha para Pre-Prod mediante autorização estrita.

1. **Verificação de Critérios:** Verifique os resultados dos testes e confirme que todos os critérios de aceite foram atendidos e que não existem defeitos pendentes de correção.
2. **Mensagem de Aprovação:** Apresente a mensagem oficial de aprovação e **aguarde autorização explícita de Victor antes de publicar**.
3. **Publicação no Azure DevOps:** Após aprovação, publique o comentário na tarefa pelo browser e confirme visualmente a publicação.
4. **Solicitação de Movimentação:** **Solicite autorização de Victor antes de mover a tarefa para Pre-Prod**.
5. **Movimentação do Card:** Após autorização, mova a tarefa para a coluna **Pre-Prod** no board do Azure DevOps pelo browser, **preservando o responsável original da tarefa**.
6. **Confirmação:** Confirme visualmente a movimentação pelo browser.

Encerre no formato padrão:
**Etapa atual:** [Nome da etapa]  
**O que foi realizado:** [Resumo]  
**Resultados:** [Resultados reais]  
**Evidências:** [Screenshots/Confirmação de Movimentação]  
**Próxima etapa:** Validação no ambiente de Pre-Prod  
**Status:** Aguardando aprovação de Victor.
