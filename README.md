# dotfiles

This repository includes my configuration files for **neovim**, **fish**, **kitty** & more.

Install them using make:

```bash
# Clone and enter the repository
git clone https://github.com/zorreth/dotfiles
cd dotfiles

# Create symlinks
fish ./dotfiles.fish
```

This should create package symlinks in your `~/.config` directory.

To remove the installed symlinks, use:

```bash
fish ./dotfiles.fish unlink
```

