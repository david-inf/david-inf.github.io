# Deployment

Every push to `main` publishes the site to GitHub Pages ([workflow](../.github/workflows/hugo.yml)). The build runs `make build`, the same container used locally.

```mermaid
flowchart LR
    A[Edit content]:::local --> B[make dev<br/>preview]:::local
    B --> C[git push main]:::git
    C --> D[GitHub Actions<br/>make build]:::ci
    D --> E[GitHub Pages]:::live

    classDef local fill:#dbeafe,stroke:#1d4ed8,color:#0f172a
    classDef git fill:#fef3c7,stroke:#b45309,color:#0f172a
    classDef ci fill:#ede9fe,stroke:#6d28d9,color:#0f172a
    classDef live fill:#dcfce7,stroke:#15803d,color:#0f172a
```

The workflow can also be started by hand from the Actions tab.
