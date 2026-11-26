# Fluxo Operacional Supervisionado — Skill Victor

```mermaid
flowchart TD
    A["/Analise + ID"] --> B["Analizar código-fonte"]
    B --> C["Apresentar análise"]
    C --> D{"Victor autorizou?"}
    D -- Não --> C
    D -- Sim --> E["Abrir browser do Antigravity"]
    E --> F["Acessar tarefa no Azure DevOps"]
    F --> G["Apresentar requisitos identificados"]
    G --> H{"Victor autorizou?"}
    H -- Não --> G
    H -- Sim --> I["Elaborar Quality Activity"]
    I --> J{"Victor aprovou documento?"}
    J -- Não --> I
    J -- Sim --> K["Publicar Quality Activity"]
    K --> L["Atribuir a Victor Valente"]
    L --> M["Apresentar planejamento dos testes"]
    M --> N{"Victor autorizou?"}
    N -- Não --> M
    N -- Sim --> O["Abrir ERP no browser (Modo Visual)"]
    O --> P["Executar testes e capturar evidências"]
    P --> Q["Apresentar resultados"]
    Q --> R{"Resultado"}
    R -- Sucesso --> S["Aguardar /Aprovado"]
    R -- Falha --> T["Aguardar /Erro"]
    R -- Bloqueado --> U["Aguardar orientação"]
```
