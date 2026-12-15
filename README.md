# dotfiles

Personal collection of dotfiles. I use these tools.

- **AeroSpace** -> Tiling window manager for Mac.
 Provides also hooks to set up what to do with certain apps when opened regarding their tiling, most of the apps move to their specific workspace and/or are set to float.
 Also where I set up my keybinds to launch my most used apps.
  - Changing tabs and workspaces is linked to the **alt** key with vim motion. Moving tabs, fullscreen and floating layouts are linked to **alt + shift**

- **Bat** -> A nicer and styled cat. Aliased in the zsh config (cat -> bat). The config file sets what the command shows and the theme it uses. To change the theme run `bat --list-themes`

- **Ghostty** -> The current terminal emulator I use. Config changes the theme, font and window appearance.
  - Reload the config with `cmd+shift+,`

- **Claude** -> One-line status line for Claude Code (folder, model, mode, context and 5h usage bars). On a new machine, after `stow .`, add `"statusLine": {"type": "command", "command": "bash ~/.config/claude/statusline.sh"}` to `~/.claude/settings.json` (needs `jq`).

- **Git** -> One file for configuring git profiles. Another one for folders to ignore on all repos (AI settings). One final file with an small script meant to automate the generation of ssh keys using `ssh-keygen`, `ssh-agent` and `ssh-add`.

- **IPython** -> Loads the `autoreload` extension and runs `%autoreload 2` on startup, so imported modules are reloaded automatically when their source changes.

- **homebrew/leaves.txt** -> Paquetes que tengo descargados a través de homebrew. (Debería de revisarme esto pq no querría descargármelos todos en un futuro)

## Theme

**moonfly** everywhere (bluz71): dark-bone #181714 background (warm, matches Obsidian's Bone light mode), vivid code colours, red #ff5454 as the accent, green #8cc85f for success.
- Ghostty `theme=Moonfly` (built in), Neovim `bluz71/vim-moonfly-colors`, bat `ansi` (follows the terminal), herdr `terminal` + custom tokens.
- starship: square `┌─` / `└─▶` connector, white arrow, green ✓ / red ✗.
- fzf from moonfly's upstream extras, lsd `colors.yaml`, tv `themes/moonfly.toml` (set `theme = "moonfly"` under `[ui]` in the local tv config).
- Rollback: everything before this lives at commit `8387e46` (Tokyo Night).

**Fontwise** I've stuck with Monaspace Argon for some while now.
