
# Neovim Configuration for Termux

My personal Neovim configuration built with **Lua**, powered by [lazy.nvim](https://github.com/folke/lazy.nvim) as the plugin manager.

Designed for **Termux on Android**, with support for LSP, autocompletion, Treesitter, Telescope, file navigation, and more.

## 📁 Directory Structure

```text
nvim/
├── init.lua
├── lazy-lock.json
└── lua/
    ├── config/
    │   ├── keymaps.lua
    │   └── options.lua
    └── plugins/
        ├── autopairs.lua
        ├── colorscheme.lua
        ├── completion.lua
        ├── dashboard.lua
        ├── lsp.lua
        ├── nvim-tree.lua
        ├── telescope.lua
        └── treesitter.lua
```

## ⚙️ Installation

### 1. Update Termux Packages

Update and upgrade your Termux environment:

```bash
pkg update && pkg upgrade -y
```

### 2. Install Dependencies

Install the required packages:

```bash
pkg install -y neovim git curl wget unzip ripgrep fd
```

Install additional build dependencies:

```bash
pkg install -y clang make cmake pkg-config
```

### 3. Clone Configuration

Clone this repository into your Neovim configuration directory:

```bash
git clone https://github.com/shvnix/nvim-termux.git ~/.config/nvim
```

### 4. Install lazy.nvim

Clone the lazy.nvim plugin manager:

```bash
git clone --filter=blob:none --branch=stable \
https://github.com/folke/lazy.nvim.git \
~/.local/share/nvim/lazy/lazy.nvim
```

### 5. Install JetBrainsMono Nerd Font

This configuration uses **JetBrainsMono Nerd Font** for icons and proper glyph rendering.

Download the font:

```bash
mkdir -p ~/.termux
cd "$HOME"

curl -fLo JetBrainsMono.zip \
https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip
```

Extract the font:

```bash
unzip -o JetBrainsMono.zip -d ~/.termux
```

Copy the font file into Termux's font location:

```bash
cp ~/.termux/JetBrainsMonoNerdFont-Regular.ttf ~/.termux/font.ttf
```

Restart Termux to apply the font.

**Important:** Set JetBrainsMono Nerd Font as your Termux font to display icons correctly.

### 6. Configure Termux Extra Keys (Optional)

To improve keyboard navigation in Neovim, edit:

```bash
nano ~/.termux/termux.properties
```

Example extra keys configuration:

```text
extra-keys = [['ESC','DRAWER','KEYBOARD','HOME','UP','END','PGUP'], ['TAB','CTRL','ALT','LEFT','DOWN','RIGHT','PGDN']]
```

Apply the changes:

```bash
termux-reload-settings
```

### 7. Launch Neovim

Open Neovim:

```bash
nvim
```

On the first launch, `lazy.nvim` will automatically install the configured plugins.

## 🧩 Plugins

| Plugin Configuration | Purpose |
| -------------------- | ------- |
| `autopairs.lua` | Automatically closes brackets, parentheses, braces, and quotes |
| `colorscheme.lua` | Color scheme and editor appearance |
| `completion.lua` | Code completion |
| `dashboard.lua` | Startup dashboard |
| `lsp.lua` | Language Server Protocol |
| `nvim-tree.lua` | File explorer |
| `telescope.lua` | Fuzzy finder and search |
| `treesitter.lua` | Syntax highlighting and code parsing |

## 🔄 Updating Plugins

Open Neovim and run:

```vim
:Lazy sync
```

To update plugins:

```vim
:Lazy update
```

## 📦 Access Android Storage

To access Android internal storage from Termux:

```bash
termux-setup-storage
```

Allow storage permission when prompted.

Your shared internal storage will be accessible at:

```text
~/storage/shared
```

For example:

```bash
cd ~/storage/shared
```

## 📌 Requirements

- [Termux](https://github.com/termux/termux-app) (preferably from F-Droid or GitHub)
- Neovim
- Git
- lazy.nvim
- JetBrainsMono Nerd Font
- Termux:API (optional, for Android integration)
- A terminal environment with Nerd Font support

## ⚠️ Termux Notes

- Some Linux plugins and external tools may require adjustments to work on Android.
- LSP servers must be installed separately and should support Termux's environment.
- Treesitter parsers may require compilation dependencies.
- Some plugins may depend on external executables that are not available in Termux.
- Termux uses Android's filesystem and package environment rather than a traditional Linux desktop environment.

## 📄 License

Feel free to explore, use, and customize this configuration for your own workflow.

