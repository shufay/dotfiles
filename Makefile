# Link each dotfile into $HOME, so editing ~/.zshrc edits the repo copy.
# A real file already in $HOME is moved to <name>.bak, never overwritten.
DOTFILES := .zprofile .zshrc .aliases .tmux.conf .vimrc .gitconfig

.PHONY: sync test

sync:
	@for f in $(DOTFILES); do \
	    target="$(HOME)/$$f"; \
	    if [ -e "$$target" ] && [ ! -L "$$target" ]; then \
	        mv "$$target" "$$target.bak"; \
	        echo "backed up $$target -> $$target.bak"; \
	    fi; \
	    ln -sf "$(CURDIR)/$$f" "$$target"; \
	    echo "linked $$target -> $(CURDIR)/$$f"; \
	done

test:
	@bash ./test.sh
