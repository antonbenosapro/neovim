return {
  -- Frontend: Next.js/React/TypeScript
  { import = "lazyvim.plugins.extras.lang.typescript" },
  { import = "lazyvim.plugins.extras.lang.json" },
  { import = "lazyvim.plugins.extras.lang.tailwind" },
  { import = "lazyvim.plugins.extras.formatting.prettier" },
  { import = "lazyvim.plugins.extras.linting.eslint" },

  -- Backend: Python/FastAPI
  { import = "lazyvim.plugins.extras.lang.python" },
  { import = "lazyvim.plugins.extras.test.core" },

  -- Database: PostgreSQL
  { import = "lazyvim.plugins.extras.lang.sql" },

  -- Docker support
  { import = "lazyvim.plugins.extras.lang.docker" },

  -- YAML for configs
  { import = "lazyvim.plugins.extras.lang.yaml" },

  -- TOML for Python configs (pyproject.toml)
  { import = "lazyvim.plugins.extras.lang.toml" },

  -- Git integration
  { import = "lazyvim.plugins.extras.editor.aerial" },

  -- DAP for debugging
  { import = "lazyvim.plugins.extras.dap.core" },

  -- Image preview support
  { import = "plugins.image_preview" },
}
