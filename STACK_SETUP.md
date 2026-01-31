# LazyVim Setup for Next.js + FastAPI + PostgreSQL

This configuration is optimized for full-stack development with:
- **Frontend**: Next.js (React + TypeScript)
- **Backend**: FastAPI (Python)
- **Database**: PostgreSQL

## 🚀 First Launch

When you first run `nvim`, LazyVim will automatically install all plugins and LSPs. This takes 1-2 minutes.

```bash
nvim
```

## 📁 Project Structure Support

This setup works great with projects like:
```
my-project/
├── frontend/          # Next.js app
│   ├── app/
│   ├── components/
│   ├── package.json
│   └── tsconfig.json
├── backend/           # FastAPI app
│   ├── app/
│   ├── requirements.txt
│   └── pyproject.toml
└── docker-compose.yml
```

## ⌨️ Essential Keybindings

### General
- `Space` - Leader key
- `Space + e` - Toggle file explorer
- `Space + ff` - Find files (fuzzy search)
- `Space + /` or `Space + sg` - Search in files (grep)
- `Space + ,` - Switch between recent buffers
- `Ctrl + s` - Save file (works in normal and insert mode)
- `Esc` - Clear search highlight

### Navigation
- `Ctrl + h/j/k/l` - Move between windows
- `gd` - Go to definition
- `gr` - Find references
- `K` - Show documentation/hover info
- `]]` - Next function/class
- `[[` - Previous function/class

### Code Actions
- `Space + ca` - Code actions
- `Space + cr` - Rename symbol
- `Space + cf` - Format file
- `Space + cd` - Show diagnostics

### Next.js/React Specific
- `Space + cf` - Format with Prettier
- Auto-complete imports as you type
- Auto-close JSX/TSX tags
- Tailwind CSS IntelliSense

### Python/FastAPI Specific
- `Space + cv` - Select Python virtual environment
- `Space + cn` - Generate docstring (Google style)
- `Space + tt` - Run nearest test (pytest)
- `Space + tf` - Run all tests in current file
- `Space + ts` - Toggle test summary

### Database/PostgreSQL
- `Space + db` - Toggle Database UI
- `Space + df` - Find database buffer
- `Space + dq` - Show last query info

## 🗄️ Database Setup

To connect to your PostgreSQL database, edit `~/.config/nvim/lua/plugins/database.lua`:

```lua
vim.g.dbs = {
  {
    name = 'local_dev',
    url = 'postgresql://username:password@localhost:5432/dbname'
  },
  {
    name = 'production',
    url = 'postgresql://username:password@prod-host:5432/dbname'
  },
}
```

Or use environment variables in your shell:
```bash
export DATABASE_URL="postgresql://user:pass@localhost:5432/dbname"
```

## 🐍 Python Virtual Environment

LazyVim will auto-detect virtual environments in:
- `venv/`
- `.venv/`
- `env/`
- `.env/`

To manually select a venv: `Space + cv`

## 🎨 Formatting

Auto-formatting is enabled on save:
- **TypeScript/JavaScript/React**: Prettier
- **Python**: Black + isort
- **SQL**: sqlfmt

To disable auto-format on save, edit `~/.config/nvim/lua/plugins/nextjs.lua` or `python-fastapi.lua` and remove:
```lua
format_on_save = {
  timeout_ms = 500,
  lsp_fallback = true,
},
```

## 🧪 Testing

### Python (pytest)
- `Space + tt` - Run test under cursor
- `Space + tf` - Run all tests in file
- `Space + ts` - Toggle test summary panel

### JavaScript/TypeScript
LazyVim includes test support for Jest/Vitest (configure as needed).

## 🐛 Debugging

DAP (Debug Adapter Protocol) is configured for:
- Python (debugpy)
- Node.js/TypeScript

**Debug keybindings:**
- `Space + db` - Toggle breakpoint
- `Space + dc` - Continue
- `Space + di` - Step into
- `Space + do` - Step over
- `Space + dr` - REPL

## 📦 Installed Tools

### Frontend
- TypeScript Language Server (vtsls)
- Tailwind CSS LSP
- ESLint
- Prettier
- Emmet

### Backend
- Pyright (Python LSP)
- Ruff (Linter & Formatter)
- Black (Formatter)
- isort (Import sorter)
- mypy (Type checker)

### Database
- SQL LSP (sqlls)
- SQL Formatter (sqlfmt)
- Database UI (vim-dadbod-ui)

### Other
- Docker LSP
- YAML LSP
- TOML LSP

## 🔧 Customization

All plugin configs are in `~/.config/nvim/lua/plugins/`:
- `nextjs.lua` - Next.js/React/TypeScript config
- `python-fastapi.lua` - Python/FastAPI config
- `database.lua` - PostgreSQL/SQL config
- `extras.lua` - LazyVim extras imports

## 💡 Tips

1. **Multiple cursors**: `Ctrl + n` on a word, then repeat to select more occurrences
2. **Command palette**: `Space + Space` then type commands
3. **File tree**: `Space + e` (use `a` to add file, `d` to delete, `r` to rename)
4. **Terminal**: `Ctrl + /` to toggle terminal
5. **Git**: Built-in Git signs in gutter, use `Space + gg` for lazygit

## 🆘 Troubleshooting

### LSP not working?
Check LSP status: `:LspInfo`

### Python venv not detected?
Manually select: `Space + cv`

### Database connection failing?
Check connection string in `database.lua`

### Want to update plugins?
`:Lazy` then press `U` to update all

## 📚 Learn More

- LazyVim docs: https://www.lazyvim.org
- Neovim basics: `:Tutor` (built-in tutorial)
- Which-key: Press `Space` and wait to see available commands
