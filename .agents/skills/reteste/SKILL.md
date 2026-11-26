---
name: reteste
description: >-
  Executa a etapa /Reteste da Skill Victor no ERP IzzyWay sob modo supervisionado. Apresenta o histórico da correção,
  revalida os cenários reprovados no browser visual, atualiza a Quality Activity e prepara o comentário separado
  mediante autorização explícita de Victor. Uso: /reteste <ID>
---

# /Reteste [ID] — Fluxo Supervisionado

Este comando revalida correções entregues pelo desenvolvedor sob supervisão contínua.

1. **Histórico e Correção:** Apresente o histórico anterior, os Bugs abertos e as alterações do novo commit disponibilizado. **Aguarde aprovação de Victor.**
2. **Planejamento de Reteste:** Apresente os cenários reprovados que serão reexecutados e as regressões associadas. **Aguarde aprovação de Victor.**
3. **Execução no Browser:** Abra o ERP Web no browser integrado (modo visual headed) e execute os testes pela interface.
4. **Resultados e Evidências:** Apresente os resultados e as novas evidências coletadas. **Aguarde aprovação de Victor antes de atualizar os documentos.**
5. **Atualização da Quality Activity:** Atualize a Quality Activity no Azure DevOps e local preservando o histórico das rodadas anteriores.
6. **Comentário de Reteste:** Prepare o comentário separado de reteste. **Aguarde aprovação antes de publicar.**
7. **Gestão de Bugs:** Mantenha os Bugs abertos para encerramento pelo desenvolvedor (o QA nunca fecha bugs).
8. **Encerramento:** Apresente o status final e aguarde comando `/Aprovado` (se sucesso) ou `/Erro` (se permanecer falha).

Encerre no formato padrão:
**Etapa atual:** [Nome da etapa]  
**O que foi realizado:** [Resumo]  
**Resultados:** [Resultados reais]  
**Evidências:** [Screenshots/IDs]  
**Próxima etapa:** [Próxima ação]  
**Status:** Aguardando aprovação de Victor.
