-- Consolidated Mason tool installation for Next.js + FastAPI + PostgreSQL stack
return {
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        -- TypeScript/JavaScript/React/Next.js
        "typescript-language-server",
        "vtsls",
        "eslint-lsp",
        "prettier",
        "prettierd",

        -- Tailwind CSS
        "tailwindcss-language-server",

        -- HTML/CSS
        "html-lsp",
        "css-lsp",
        "emmet-ls",

        -- Python/FastAPI
        "pyright",
        "basedpyright",
        "black",
        "isort",
        "ruff",
        "ruff-lsp",
        "mypy",
        "debugpy",

        -- SQL/PostgreSQL
        "sqlls",
        "sqlfmt",
        "sqlfluff",

        -- JSON/YAML/TOML
        "json-lsp",
        "yaml-language-server",

        -- Docker
        "dockerfile-language-server",
        "docker-compose-language-service",

        -- Shell
        "shfmt",
      },
    },
  },
}
