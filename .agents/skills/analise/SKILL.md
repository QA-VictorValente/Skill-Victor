---
name: analise
description: >-
  Executa a etapa /Analise da Skill Victor no ERP IzzyWay sob modo supervisionado em 8 etapas. Analisa o código,
  abre o browser visual no Azure DevOps, elabora e publica a Quality Activity atribuída a Victor Valente, executa
  os testes no ERP Web (QA ou Pre-Prod se Hotfix) e aguarda aprovação de Victor a cada etapa. Uso: /analise <ID>
---

# /Analise [ID] — Fluxo de 8 Etapas (Execução Contínua até Etapa 08)

O comando `/Analise` executa a esteira oficial de qualidade de ponta a ponta de forma **autônoma da Etapa 01 até a Etapa 08**, sem pausar para pedir permissão intermediária. Ao concluir a Etapa 08 (relatório final e documentação no Azure DevOps finalizada), ele interrompe e aguarda a decisão de Victor (`/aprovado`, `/finalizado` ou `/erro`).

**REGRA DE OURO:** O comando `/Analise` **NUNCA move o card da tarefa principal** de coluna. A tarefa permanece na coluna em que está até a decisão por comando posterior.

---

### Etapa 01 — Análise do código
1. Identifique os arquivos alterados e commits associados à tarefa no repositório `ERP`.
2. Investigue possíveis impactos funcionais e visuais para o cliente, integridade de dados e riscos de regressão.
3. Não sugira refatorações ou melhorias exclusivamente técnicas nesta etapa.
4. Apresente os resultados da análise técnica.
5. Finalize no formato padrão e **aguarde aprovação de Victor** para a próxima etapa.

---

### Etapa 02 — Consulta ao Azure DevOps
1. Consulte a tarefa solicitada no Azure DevOps via REST API (`https://dev.azure.com/izzyway/ERP/_apis/wit/workitems/<ID>`).
2. Obtenha descrição, requisitos, comentários, anexos e itens vinculados.
3. Apresente os requisitos identificados, regras de negócio, critérios de aceite e eventuais dúvidas.
4. Finalize no formato padrão e **aguarde aprovação de Victor** para a próxima etapa.

---

### Etapa 03 — Elaboração da Quality Activity
1. Verifique se já existe uma Quality Activity vinculada à tarefa no Azure DevOps.
2. Elabore uma nova documentação ou prepare a complementação da existente conforme o template oficial da Skill Victor (títulos H2/H3, negritos e checkboxes).
3. Apresente o conteúdo completo no chat (Localização, Módulos, Cenário Macro, Passo a Passo por CT, Critérios de Aceite com checkboxes: - [x] para testados com sucesso e - [ ] para não atendidos).
4. Finalize no formato padrão e **aguarde aprovação de Victor** antes de publicar.

---

### Etapa 04 — Publicação da Quality Activity
1. Após autorização expressa, utilize a REST API do Azure DevOps para criar ou atualizar a Quality Activity.
2. Defina o título obrigatoriamente no formato: `[ID da tarefa principal] - [Título da tarefa principal]`.
3. Atribua obrigatoriamente a Quality Activity a **Victor Valente** (`VICTOR SOUZA`), com State `In Progress`.
4. Vincule a Quality Activity como item filho (*Child*) da tarefa original.
5. Salve também o arquivo físico na raiz `QUALITY_ACTIVITY_<ID>.txt` e a planilha de casos de teste `TC_<Modulo>_<ID>_<Data>.csv`.
6. Apresente o ID, link e responsável.
7. Finalize no formato padrão e **aguarde aprovação de Victor** para a próxima etapa.

---

### Etapa 05 — Planejamento dos testes
1. Apresente a matriz de testes detalhada: cenários funcionais, visuais, negativos e de regressão que serão executados.
2. Informe o ambiente oficial da execução:
   - Se task **Hotfix**: ambiente de **Pre-Prod**.
   - Demais demandas: ambiente de **QA**.
3. Especifique os dados necessários (massa de teste, empresa sandbox, itens, quantidades) e possíveis consequências das operações.
4. Finalize no formato padrão e **aguarde aprovação de Victor** antes de iniciar os testes.

---

### Etapa 06 — Execução dos testes
1. Abra o ERP Web no browser integrado (modo visual headed) ou utilize a ferramenta de interação com o PDV Desktop.
2. Execute estritamente os cenários que foram autorizados por Victor.
3. Confirme na interface as suspeitas identificadas durante a análise do código.
4. Caso encontre um defeito, continue os demais testes possíveis.
5. Capture evidências reais (prints das telas de validação e logs de erro).
6. Apresente os resultados individuais de cada cenário executado.
7. Finalize no formato padrão e **aguarde aprovação de Victor** antes de atualizar a documentação.

---

### Etapa 07 — Atualização da documentação
1. Crie ou atualize a Quality Activity no Azure DevOps via REST API e os arquivos físicos locais (`QUALITY_ACTIVITY_<ID>.txt` e planilha CSV).
2. Realize o upload das imagens de evidência para a Quality Activity se aplicável.
3. **NÃO publique comentário no card da tarefa principal:** A postagem de comentários oficiais com defeitos e evidências anotadas é realizada **EXCLUSIVAMENTE durante a etapa `/Erro`** (ou `/Aprovado`/`/Finalizado`).
4. Preserve rigorosamente o responsável original da tarefa principal.
5. Apresente a documentação e os erros detalhados no chat.
6. Prossiga para a Etapa 08.

---

### Etapa 08 — Relatório final
1. Apresente o resumo consolidado no chat: cenários aprovados, reprovados, bloqueados e defeitos confirmados.
2. A etapa `/Analise` encerra aqui: com o teste executado, os erros reportados no chat e a Quality Activity criada/atualizada no Azure DevOps.
3. **REGRA DE OURO:** O comando `/Analise` **NUNCA move o card da tarefa principal** de coluna nem posta comentário no card principal.
4. Finalize no formato padrão e **aguarde o comando de decisão de Victor**:
   - Se a tarefa estiver em **QA** e aprovada: aguardar comando **`/Aprovado`** (moverá para Pre-Prod e notificará Teams).
   - Se a tarefa estiver em **Pre-Prod** e aprovada: aguardar comando **`/Finalizado`** (moverá para Finalizado e notificará Teams).
   - Se houver reprovação em qualquer ambiente: aguardar comando **`/Erro`** (postará os comentários com prints anotados no card principal, moverá para Correção com status/tag `Waiting-Correction` e abrirá os Bugs).
