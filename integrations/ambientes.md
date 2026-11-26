# Integrações e descoberta
Use ferramentas e integrações realmente disponíveis no Antigravity. Não presuma nomes de MCP, APIs, campos ou permissões.
## Azure DevOps
Descubra organização, projeto, board, tipos de Work Item, campos obrigatórios, vínculos, identidade de Victor Valente e colunas QA, Correção, Pre-Prod, Finalizado. Valide mapeamento de coluna/estado antes de mover. Consulte tarefas, comentários, critérios, PRs e histórico. Não substitua Quality Activity por outro tipo sem autorização. Se houver múltiplas identidades ou projetos, pergunte.
## Repositório
Identifique a alteração por PR vinculado, branch ou commits comprovadamente associados à tarefa. Pode consultar metadados mínimos da tarefa para localizar o código antes da análise detalhada. Registre base, revisão e arquivos analisados. Se não houver associação confiável, solicite informação; não analise diff aleatório. Não faça checkout destrutivo nem altere arquivos.
## ERP Web e PDV
Use navegador e ferramenta de interação desktop disponíveis, respectivamente. Teste pela interface real, no ambiente autorizado para o tipo de tarefa:
- **Task do tipo Hotfix:** Testar diretamente no ambiente de Pre-Prod.
- **Demais tipos de task:** O primeiro teste deve ser realizado no ambiente de QA.
ERP QA conhecido: https://qa.izzyway.com.br/ (confirmar configuração). Pre-Prod e PDV: descobrir configuração ou solicitar ao usuário. Confirme versão implantada e relação com alteração. Não presuma acesso, credenciais ou sucesso. Capture evidências reais. Se ferramenta ou ambiente indisponível, marque cenários bloqueados. Nunca use produção como alternativa automática.
