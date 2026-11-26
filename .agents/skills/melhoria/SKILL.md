---
name: melhoria
description: >-
  Executa a etapa /Melhoria da Skill Victor no ERP IzzyWay. Realiza análise técnica independente de código
  (boas práticas, manutenibilidade, duplicidade, arquitetura) sem impactar o board ou criar bugs, apresentando
  as sugestões exclusivamente a Victor. Uso: /melhoria <ID>
---

# /Melhoria [ID] — Análise Técnica

Este comando executa a análise técnica de boas práticas sem impacto em cards ou board.

1. **Análise Técnica:** Analise o código associado à tarefa sob as óticas de manutenibilidade, performance, duplicidade, boas práticas e arquitetura.
2. **Apresentação:** Apresente as sugestões contendo arquivo, trecho atual, código sugerido, justificativa técnica, benefício esperado e risco associado.
3. **Avaliação Exclusiva:** Apresente as sugestões exclusivamente no chat e **aguarde avaliação de Victor**.
4. **Restrições Inegociáveis:** Não modifique o código-fonte, não crie Bugs, não publique comentários no Azure DevOps e não mova nem reprove a tarefa.

Encerre no formato padrão:
**Etapa atual:** Análise Técnica de Melhorias  
**O que foi realizado:** [Resumo da análise de código]  
**Resultados:** [Sugestões levantadas]  
**Evidências:** [Trechos de código / Arquivos]  
**Próxima etapa:** Avaliação das sugestões por Victor  
**Status:** Aguardando avaliação de Victor.
