# /Analise [ID] — Fluxo Supervisionado em 8 Etapas

Este comando executa a esteira oficial de análise de qualidade em 8 etapas estritamente supervisionadas. A skill DEVE parar ao final de cada etapa e aguardar autorização explícita de Victor antes de avançar.

---

### Etapa 01 — Análise do código
1. Identifique os arquivos alterados e commits associados à tarefa no repositório `ERP`.
2. Investigue possíveis impactos funcionais e visuais para o cliente, integridade de dados e riscos de regressão.
3. Não sugira refatorações ou melhorias exclusivamente técnicas nesta etapa.
4. Apresente os resultados da análise técnica.
5. Finalize no formato padrão e **aguarde aprovação de Victor** para a próxima etapa.

---

### Etapa 02 — Consulta ao Azure DevOps
1. Abra o browser do Antigravity (modo visual).
2. Acesse a tarefa solicitada no Azure DevOps (`https://dev.azure.com/izzyway/ERP/_workitems/edit/<ID>`).
3. Consulte descrição, requisitos, comentários, anexos e itens vinculados.
4. Apresente os requisitos identificados, regras de negócio, critérios de aceite e eventuais dúvidas.
5. Finalize no formato padrão e **aguarde aprovação de Victor** para a próxima etapa.

---

### Etapa 03 — Elaboração da Quality Activity
1. Verifique se já existe uma Quality Activity vinculada à tarefa no Azure DevOps.
2. Elabore uma nova documentação ou prepare a complementação da existente conforme o template oficial da Skill Victor.
3. Apresente o conteúdo completo no chat (Localização, Módulos, Cenário Macro, Passo a Passo por CT, Critérios de Aceite).
4. Finalize no formato padrão e **aguarde aprovação de Victor** antes de publicar.

---

### Etapa 04 — Publicação da Quality Activity
1. Após autorização expressa, utilize o browser integrado para criar ou atualizar a Quality Activity no Azure DevOps.
2. Atribua obrigatoriamente a Quality Activity a **Victor Valente** (`VICTOR SOUZA`).
3. Vincule a Quality Activity como item filho (*Child*) da tarefa original.
4. Salve também o arquivo físico na raiz `QUALITY_ACTIVITY_<ID>.txt` e a planilha de casos de teste `TC_<Modulo>_<ID>_<Data>.csv`.
5. Confirme visualmente a criação ou atualização pelo browser.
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
1. Atualize a Quality Activity no Azure DevOps e o arquivo físico local com os resultados e evidências autorizados.
2. Preencha a tabela de execução com os status reais (Passou / Falhou / Bloqueado / Inconclusivo).
3. Preserve o histórico de execuções anteriores.
4. Apresente a documentação atualizada no chat.
5. Finalize no formato padrão e **aguarde aprovação de Victor** para a apresentação do relatório final.

---

### Etapa 08 — Relatório final
1. Apresente o resumo consolidado: cenários aprovados, reprovados, bloqueados e não executados.
2. Apresente os defeitos confirmados com diagnóstico preliminar e as observações técnicas.
3. Não crie Bugs nem movimente a tarefa automaticamente.
4. Finalize no formato padrão e **aguarde o comando /Aprovado ou /Erro**.
