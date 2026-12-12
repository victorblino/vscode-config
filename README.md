# vscode-config

Minha configuração do VS Code: escuro, sem animação, sem IA e com lint em tudo.

## O que tem

| Pasta | O que é |
|---|---|
| `settings/` | `settings.json`: fonte, tema, terminal, lint, desempenho |
| `extensions/` | `extensions.txt`: lista das extensões |
| `scripts/` | `install.ps1`: instala tudo de uma vez |

**Fonte:** Fira Code (com ligaduras)
**Tema:** JetBrains Deep Dark + ícones JetBrains
**Extensões:** Error Lens, ESLint, Prettier, EditorConfig, SonarQube for IDE

## Instalação (Windows)

Requer o VS Code instalado, com o comando `code` disponível no terminal.

```powershell
git clone https://github.com/victorblino/vscode-config.git
cd vscode-config
powershell -ExecutionPolicy Bypass -File scripts/install.ps1
```

O script instala a Fira Code, as extensões e copia o `settings.json`.
Antes, ele faz um backup do seu `settings.json` atual com o nome `settings.json.bak`.
