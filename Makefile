PACKAGES := nvim kitty fish hypr waybar fastfetch dunst gammastep sway

CONFIG_DIR := $(HOME)/.config
DOTFILES_DIR := $(CURDIR)

.PHONY: all link unlink

all: link

link:
	mkdir -p $(CONFIG_DIR)

	@for name in $(PACKAGES); do \
		if [ -d $(CONFIG_DIR)/$$name ] && [ ! -L $(CONFIG_DIR)/$$name ]; then \
			echo "Found existing $$name configuration, moving it into $$name.old"; \
			mv $(CONFIG_DIR)/$$name $(CONFIG_DIR)/$$name.old; \
		fi; \
		ln -sfn $(DOTFILES_DIR)/$$name $(CONFIG_DIR)/$$name; \
	done

unlink:
	@for name in $(PACKAGES); do \
		rm -f $(CONFIG_DIR)/$$name; \
	done
