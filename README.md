# Dotfiles

**Always use `--no-folding` for Pi.** On a fresh machine, Stow can link all of `~/.pi` into this repo. Pi would then write credentials, sessions, and caches into the checkout.

## New machine

1. Install Git, GNU Stow, and the applications you want to configure.
2. Clone the repo with the tmux plugin submodules:

   ```sh
   git clone --recurse-submodules git@github.com:lucastcottle/dotfiles.git ~/repos/dotfiles
   cd ~/repos/dotfiles
   ```

3. Preview the links. Choose only the packages you need. Do not run `stow *`.

   ```sh
   stow -nv --no-folding -t "$HOME" zsh tmux nvim starship pi
   ```

4. If Stow reports conflicts, compare the existing files and move them to a safe location. Avoid `--adopt` unless you want local files to replace the repo copies.
5. Repeat the command without `-n` to create the links:

   ```sh
   stow -v --no-folding -t "$HOME" zsh tmux nvim starship pi
   ```

## Pi

Stow links `AGENTS.md`, `mcp.json`, the STE skill, and a settings template. Check the executable paths in `~/.pi/agent/mcp.json` before you start Pi.

If you do not have `settings.json`, copy the template once:

```sh
cp -n ~/.pi/agent/settings.json.example ~/.pi/agent/settings.json
```

Keep `settings.json` local. Pi writes device and version information to it. Never put tokens in the linked `mcp.json`.

## Other packages and exceptions

- **Shell and apps:** `bat`, `foot`, `ghostty`, `k9s`, `opencode`, `wezterm`.
- **Linux desktop:** `rofi`, `sway`, `user-dirs`, `waybar`. Check the Sway monitor settings and XDG directory paths first.
- **Linux audio:** `pipewire` sets a 48 kHz clock. `wireplumber` sets device rules for Yamaha and Logitech USB audio hardware.
- **tmux:** If the plugins are missing, run `git submodule update --init --recursive` from the repo root.
- **Firefox:** Use `about:profiles` to find the active profile root. Create its `chrome` directory and run `stow -t /path/to/profile/chrome firefox`.
- **macOS:** Run `bash macos/theme.sh` manually to change the appearance and wallpaper. Do not stow `macos` or `docs`.

## Update or remove links

Edits to linked files do not need another Stow run. From `~/repos/dotfiles`, choose one command:

- Refresh links after you add or remove files: `stow --no-folding -t "$HOME" -R pi`
- Remove links but keep the repo files: `stow --no-folding -t "$HOME" -D pi`
