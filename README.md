# Linux Config

Linux configuration for Ansible, Neovim, tmux, LazyVim, and Lazygit.

## Requirements

- Linux
- Git, curl, wget, unzip, tar, `fc-list`, and sudo
- Neovim 0.11 or newer; Neovim 0.12 is recommended
- Node.js and npm for TypeScript tools and Markdown preview
- Python 3 for Python development
- Rust and Cargo for Rust development
- Ansible for the Ansible playbooks
- A Nerd Font for Neovim icons

The setup script downloads the x86_64 Linux Lazygit archive. Review it before using this setup on ARM or another operating system.

## Install

Back up existing configuration first:

```bash
mv ~/.config/nvim ~/.config/nvim.backup 2>/dev/null || true
mv ~/.tmux.conf ~/.tmux.conf.backup 2>/dev/null || true
```

Install the configuration:

```bash
git clone https://github.com/asminkarki012/Linux-config.git ~/Linux-config
cd ~/Linux-config
bash setup_config.sh
```

The script installs the Neovim configuration, tmux configuration, JetBrainsMono Nerd Font, Lazygit, and tmux TPM when missing.

## Ansible

```bash
# Ubuntu/Debian
sudo apt install ansible

# Fedora
sudo dnf install ansible
```

Check and run the appropriate playbook:

```bash
ansible-playbook --check ubuntu-ansible-playbook.yml
ansible-playbook ubuntu-ansible-playbook.yml
ansible-playbook fedora-ansbile-playbook.yml
```

## Neovim

Start Neovim after installation:

```bash
nvim
```

LazyVim installs the plugins. Mason installs the configured tools automatically.

```vim
:Lazy sync
:Mason
:checkhealth
```

The Mason setup includes Ruff, Pyright, debugpy, Biome, CodeLLDB, js-debug-adapter, Stylua, and shell tools. Language extras add their own required tools.

## Formatting and linting

```text
Space c f    Format the current file
```

Configured tools:

- Python: Ruff formatter and linter, Pyright LSP
- JavaScript, TypeScript, JSON: Biome formatter and linter
- Lua: Stylua
- Shell: shfmt

Check the active formatter:

```vim
:ConformInfo
```

## Tasks and tests

Overseer manages build, run, and shell tasks:

```text
Space o o    Toggle task list
Space o r    Run a task
Space o s    Run a shell task
```

Neotest runs supported tests and shows structured results:

```text
Space t r    Run nearest test
Space t f    Run the current test file
Space t T    Run all tests
Space t s    Toggle test summary
Space t o    Show test output
Space t S    Stop tests
Space t d    Debug nearest test
```

Python tests use `neotest-python`. Rust tests use the Rustaceanvim adapter. Project test runners and dependencies must still be installed in each project.

## Git review and code context

Diffview provides a multi-file Git diff, file history, and merge-conflict view.

```text
Space g v    Open changes against the index
Space g V    Open history for the current file
Space g q    Close Diffview
```

Other commands:

```vim
:DiffviewOpen
:DiffviewFileHistory
:DiffviewClose
```

Treesitter Context keeps the current function or class context visible while scrolling. Toggle it with:

```text
Space u t
```

## Debugging

This setup uses `nvim-dap` and `nvim-dap-view`. It does not use `nvim-dap-ui`.

Adapters:

- Rust: CodeLLDB
- Python: debugpy
- JavaScript and TypeScript: js-debug-adapter

Mappings:

```text
Space db    Toggle breakpoint
Space dB    Conditional breakpoint
Space dc    Start or continue
Space dX    Clear breakpoints
Space di    Step into
Space dO    Step over
Space do    Step out
Space dP    Pause
Space dt    Terminate
Space du    Open DAP view
Space dU    Close DAP view
Space dh    Hover expression
Space dW    Add watch expression
Space dV    Toggle virtual text
```

DAP view sections:

```text
B    Breakpoints
S    Scopes
W    Watches
T    Threads and call stack
R    REPL
C    Console
g?   Help
```

`.vscode/launch.json` is optional. Add it for custom arguments, environment variables, attach configurations, or multiple launch configurations. `nvim-dap` loads it automatically.

## Markdown

```text
Space u m    Toggle in-editor Markdown rendering
Space c p    Toggle browser preview
```

The browser preview supports Mermaid diagrams:

````markdown
```mermaid
flowchart TD
    A[Start] --> B[Finish]
```
````

If the preview is not built:

```vim
:Lazy build markdown-preview.nvim
```

## New laptop checklist

1. Install the requirements.
2. Clone the repository to `~/Linux-config`.
3. Run `bash setup_config.sh`.
4. Start Neovim and run `:Lazy sync`.
5. Open `:Mason` and wait for missing tools to install.
6. Run `:checkhealth`.
7. Install project dependencies separately, such as `npm install`, a Python virtual environment, or `cargo build`.
