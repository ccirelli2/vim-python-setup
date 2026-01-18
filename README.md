# Vim Python Development Setup

A complete Vim configuration for Python development with IDE-like error detection, linting, and code quality checks.

## Features

- Real-time error detection for undefined variables and typos
- Syntax and style checking with Pyright and Flake8
- PEP 8 compliance indicators
- Python-specific indentation and formatting
- Trailing whitespace highlighting
- Line number display with relative numbering
- Code folding support

## Quick Setup

Run this one-liner to set up everything:

```bash
curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim && \
cp .vimrc ~/.vimrc && \
sudo apt update && sudo apt install -y python3-pip pipx && \
pipx install pyright && \
pipx install flake8 && \
vim +PlugInstall +qall
```

After running this, restart Vim and you're ready to go!

## Manual Setup

If you prefer to set up step-by-step or the quick setup doesn't work:

### Step 1: Install vim-plug (Plugin Manager)

```bash
curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
```

### Step 2: Install the .vimrc Configuration

```bash
cp .vimrc ~/.vimrc
```

Or create a symlink if you want to keep it in sync with this repo:

```bash
ln -sf $(pwd)/.vimrc ~/.vimrc
```

### Step 3: Install Python Package Managers

On Debian/Ubuntu systems:

```bash
sudo apt update
sudo apt install python3-pip pipx
```

On other systems, consult your package manager documentation.

### Step 4: Install Python Linting Tools

```bash
pipx install pyright
pipx install flake8
```

**Why pipx?** Python 3.12+ uses PEP 668 which prevents system-wide pip installations. pipx installs each tool in its own isolated environment, which is the recommended approach.

### Step 5: Install Vim Plugins

Open Vim and run:

```vim
:PlugInstall
```

Wait for the installation to complete, then restart Vim.

## Verification

To verify everything is working:

1. Check that the linting tools are installed:
   ```bash
   pyright --version
   flake8 --version
   ```

2. Create a test Python file:
   ```bash
   vim test.py
   ```

3. Type some code with errors:
   ```python
   print(undefined_variable)
   my_var = 5
   print(my_vaar)  # typo
   ```

4. You should see error markers (✗) appear in the left margin within a couple seconds

## What You'll See

When writing Python code, ALE will automatically highlight:

- **Undefined variables**: Red ✗ marker in the left margin
- **Typos in variable names**: Flagged immediately as you type
- **Syntax errors**: Highlighted in real-time
- **PEP 8 style violations**: Yellow ⚠ markers for warnings
- **Error messages**: Displayed at the bottom when cursor is on the error line

## Useful Vim Commands

### ALE Commands

- `:ALENext` - Jump to next error
- `:ALEPrevious` - Jump to previous error
- `:ALEToggle` - Toggle ALE on/off
- `:ALEDetail` - Show detailed error information

### General Navigation

- `Ctrl+]` - Jump to definition (if tags are set up)
- `gd` - Go to local declaration
- `K` - Show documentation (if configured)

## Customization

### Changing Linters

Edit the ALE configuration in `.vimrc`:

```vim
let g:ale_linters = {
\   'python': ['pyright', 'flake8', 'pylint'],
\}
```

Available Python linters: `pyright`, `flake8`, `pylint`, `mypy`, `bandit`

### Adding Auto-formatting

Install a formatter:

```bash
pipx install black
```

Then add to `.vimrc`:

```vim
let g:ale_fixers = {
\   'python': ['black', 'isort'],
\}
let g:ale_fix_on_save = 1
```

### Adjusting Lint Sensitivity

To reduce the frequency of linting (useful on slower machines):

```vim
let g:ale_lint_on_text_changed = 'normal'  " Only lint in normal mode
let g:ale_lint_delay = 1000                " Wait 1 second before linting
```

## Troubleshooting

### Errors Not Showing Up

1. Check that ALE is running: `:ALEInfo`
2. Verify linters are installed: `which pyright flake8`
3. Check for errors in the ALE info output
4. Try manually running: `:ALELint`

### "command not found" for pyright/flake8

Ensure pipx bin directory is in your PATH. Add to `~/.bashrc` or `~/.zshrc`:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

Then reload your shell:

```bash
source ~/.bashrc
```

### Vim-plug Not Installing Plugins

1. Ensure you have internet connectivity
2. Try running `:PlugInstall` again
3. Check `:PlugStatus` for error messages
4. If all else fails, manually clone ALE:
   ```bash
   git clone --depth 1 https://github.com/dense-analysis/ale.git ~/.vim/plugged/ale
   ```

### PEP 668 Error When Using pip

Don't use `pip install --user`. Instead use `pipx` as shown in the instructions above. This is the recommended way for Python 3.12+.

## Remote Server Setup

To quickly set up on a remote server:

1. Clone this repository:
   ```bash
   git clone <your-repo-url> ~/vim-python-setup
   cd ~/vim-python-setup
   ```

2. Run the quick setup command from above, or follow manual steps

3. If you don't have sudo access on the remote server:
   - Download and install pyright/flake8 binaries manually, or
   - Use a Python virtual environment and add the venv bin directory to PATH

## Repository Structure

```
vim-python-setup/
├── .vimrc          # Vim configuration file
└── README.md       # This file
```

## License

Feel free to use and modify as needed.

## Contributing

Improvements and suggestions welcome! This is a personal configuration optimized for Python development.
