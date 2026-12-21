# CLAUDE.md

Dotfiles for the Mac mini (`mac_mini` branch; Apple Silicon, zsh). Other machines
have their own branches (`laptop`, `cluster`); don't assume one machine's
setup applies to another.

## Layout
- `.zprofile`: environment only (exports, PATH, Homebrew). Login shells.
- `.zshrc`: interactive setup (prompt, history, completion). Loads `.aliases`.
- `.aliases`: aliases and scp helper functions.
- `make sync` symlinks files into `$HOME` (real files are moved to `.bak`).
  `make test` checks everything in a throwaway `$HOME`.

## Rules for edits
- Only configure tools that are installed on this machine. A setup line for a
  missing tool either errors at every startup or silently does nothing.
- Environment goes in `.zprofile`; anything interactive in `.zshrc`.
- Don't export `PROMPT`.
- Run `make test` after every change.
- The user applies changes by hand: deliver full files plus a diff to read,
  not a patch to apply.

## Log

### 2026-12-21
- Worked: checking each suspected bug in a sandbox (bash, zsh 5.9, tmux 3.4)
  before reporting it, which confirmed the empty PATH entry, the unset
  `SVN_EDITOR` and the tmux styles overwriting each other. Reading the Mac
  mini's home folder listing showed which tools are installed there.
- Got wrong: guessed from the Debian header in the laptop `.bashrc` that it
  came from a Linux machine; its `/Users/shufay` paths show it is the Mac's.
- Got wrong: my first plan moved `pyenv init` into `.bashrc` while `.profile`
  still sourced `.bashrc` before setting PATH (caught while writing the diffs).
- Got wrong: wrote the first round of edits for the `laptop` branch, as one
  patch to apply, without asking which machine they were for or how the user
  wanted to apply them. They wanted files for the Mac mini, applied by hand.
- Changed: added the rules above (installed tools only, full files plus a
  diff to read) and the note that each machine has its own branch.

