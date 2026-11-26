---
name: erro
description: >-
  Executa a etapa /Erro da Skill Victor no ERP IzzyWay sob modo supervisionado. Apresenta os defeitos confirmados,
  prepara individualmente os Bugs, aguarda aprovação de Victor para cada um, publica diagnóstico e move o card
  para Correção mediante autorização explícita. Uso: /erro <ID>
---

# /Erro [ID] — Fluxo Supervisionado

Este comando executa a etapa de reporte de defeitos com estrita supervisão e confirmação visual.

1. **Apresentação dos Defeitos:** Recupere e apresente os defeitos confirmados durante os testes.
2. **Preparação dos Bugs:** Prepare individualmente cada card de Bug conforme o template oficial.
3. **Autorização Prévia:** Apresente o conteúdo do Bug e **aguarde aprovação de Victor antes de criar cada Bug**.
4. **Criação no Azure DevOps:** Após aprovação, crie o Bug via Azure DevOps REST API, atribuído ao **desenvolvedor responsável pela tarefa original** e vinculado à tarefa original.
5. **Sugestão de Correção:** Apresente a sugestão técnica de correção (arquivo, trecho afetado, correção proposta e justificativa).
6. **Comentário de Reprovação:** Prepare o comentário oficial de reprovação e **aguarde aprovação antes de publicar**.
7. **Movimentação do Card (QA ou Pre-Prod -> Correção):** Solicite autorização de Victor antes de mover a tarefa para a coluna **Correção** via Azure DevOps REST API, **preservando o responsável original**.
8. **Confirmação:** Confirme que o Bug foi criado, o comentário postado e a tarefa movimentada para **Correção**.

Encerre no formato padrão:
**Etapa atual:** [Nome da etapa]  
**O que foi realizado:** [Resumo]  
**Resultados:** [Resultados reais]  
**Evidências:** [Screenshots/IDs]  
**Próxima etapa:** [Próxima ação]  
**Status:** Aguardando aprovação de Victor.
