# dotfiles

This repository includes my configuration files for **neovim**, **fish**, **kitty** and possibly more.

Install them using make: _(Be careful as it might replace your current configuration.)_

```bash
# Clone and enter the repository
git clone https://github.com/zorreth/dotfiles
cd dotfiles

# Create symlinks
make
```

This should add necessary symlinks to your ~/.config directory.

Remove them using:

```bash
make unlink
```
