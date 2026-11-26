# 🖼️ Diretriz Oficial de Recursos Visuais & Imagens Explicativas

Sempre que o analista de QA solicitar a análise de um ticket (`"Analise <número>"`), é **obrigatório** enriquecer a resposta com o recurso visual mais explicativo e mastigado possível.

---

## 📌 Modalidades de Recursos Visuais

### 1. Comparativo "Antes vs Depois" (Lado a Lado)
* **Quando usar:** Sempre que houver alteração de logotipo, ícone, imagem, tela, posicionamento de botões ou layout visual.
* **Formatação padrão:**
  ```markdown
  | Imagem / Layout Novo (Depois) | Imagem / Layout Anterior (Antes) |
  | :---: | :---: |
  | ![Depois](/caminho/para/imagem_nova.png) | ![Antes](/caminho/para/imagem_antiga.png) |
  | **Descrição do Novo Comportamento** | **Descrição do Comportamento Anterior** |
  ```
* **Regra de Diretório:** Copiar as imagens da solução/repositório para o diretório de artefatos da conversa para garantir que a renderização funcione perfeitamente no markdown do chat.

---

### 2. Imagens Reais do Sistema / Assets
* **Quando usar:** Tickets que envolvem assets gráficos, logos, ícones, formatos de impressão ou templates visuais.
* Localizar no repositório (`Web/Content/`, `PDVDesktop/Resources/`, etc.), copiar para a pasta de artefatos e exibir a imagem em tamanho legível com legenda detalhada.

---

### 3. Diagramas Visuais Mastigados (Mermaid)
* **Quando usar:** Tickets puramente funcionais, de regras de negócio, integrações de fila (RabbitMQ), transições de status ou fluxos de tela complexos.
* **Objetivo:** Mostrar de forma ultra mastigada a sequência exata de eventos, onde o usuário clica e o que o sistema faz por trás:
  ```mermaid
  flowchart TD
      A["Tela de Origem (Ação do Usuário)"] --> B{"Condição da Regra"}
      B -->|"Cenário A"| C["Comportamento Novo Implementado"]
      B -->|"Cenário B"| D["Tratamento de Exceção / Regra Preservada"]
  ```

---

### 4. Mockups ou Snippets Estruturados de UI
* Em alterações de interface onde não há imagem binária no git (ex: criação de novos chips, filtros, modais ou grids), apresentar um mockup visual claro simulando a disposição exata da tela e os elementos adicionados.
