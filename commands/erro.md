# /Erro [ID] — Fluxo Supervisionado

Este comando executa a etapa de reporte de defeitos com estrita supervisão e confirmação visual.

1. **Apresentação dos Defeitos:** Recupere e apresente os defeitos confirmados durante os testes.
2. **Preparação dos Bugs:** Prepare individualmente cada card de Bug conforme o template oficial.
3. **Autorização Prévia:** Apresente o conteúdo do Bug e **aguarde aprovação de Victor antes de criar cada Bug**.
4. **Criação no Azure DevOps:** Após aprovação, crie o Bug via Azure DevOps REST API, atribuído ao **desenvolvedor responsável pela tarefa original** e vinculado à tarefa original.
5. **Sugestão de Correção:** Apresente a sugestão técnica de correção (arquivo, trecho afetado, correção proposta e justificativa).
6. **Comentário de Reprovação com Evidências Integradas e Sinalizadas:** O comentário oficial de reprovação deve conter obrigatoriamente as evidências (prints/imagens anexadas) inseridas no próprio corpo do comentário, com os pontos de erro sinalizados/circulados na imagem de forma intuitiva, estruturado item a item: `1 - Defeito, descrição técnica e Evidência`, `2 - Defeito, descrição técnica e Evidência`... **Aguarde aprovação antes de publicar**.
7. **Movimentação do Card:** Solicite autorização de Victor antes de mover a tarefa para a coluna **Correção** (State: `Correction`), atualizando obrigatoriamente a Tag/Status para **`Waiting-Correction`**.
8. **Confirmação:** Confirme que o Bug foi criado, o comentário postado, o status/tag atualizado para `Waiting-Correction` e a tarefa movimentada para Correção, **preservando o responsável original**.

Encerre no formato padrão:
**Etapa atual:** [Nome da etapa]  
**O que foi realizado:** [Resumo]  
**Resultados:** [Resultados reais]  
**Evidências:** [Screenshots/IDs]  
**Próxima etapa:** [Próxima ação]  
**Status:** Aguardando aprovação de Victor.
