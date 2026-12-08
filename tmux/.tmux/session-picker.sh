#!/usr/bin/env bash
# Fuzzy session picker: running sessions (●, listed first) + project dirs. Run inside a tmux popup.
# tmux server PATH can be minimal; add Homebrew (mac) dirs only where they exist
for d in /opt/homebrew/bin /usr/local/bin "$HOME/.local/bin"; do
  [ -d "$d" ] && case ":$PATH:" in *":$d:"*) ;; *) PATH="$d:$PATH" ;; esac
done
export PATH

current=$(tmux display-message -p '#S' 2>/dev/null)
running=$(tmux list-sessions -F '#{session_name}' 2>/dev/null)

# Lines are: kind <TAB> display <TAB> value  (fzf shows only the display column)
choice=$(
  {
    # Running sessions, minus the one we're in
    while IFS= read -r s; do
      [ -n "$s" ] && [ "$s" != "$current" ] && printf 'session\t● %s\t%s\n' "$s" "$s"
    done <<<"$running"
    # Project dirs, skipping any that already have a running session
    for root in "$HOME/repos" "$HOME/repos-personal"; do
      [ -d "$root" ] || continue
      for dir in "$root"/*/; do
        dir=${dir%/}
        [ -d "$dir" ] || continue
        name=$(basename "$dir" | tr '.:' '__')
        grep -qxF -- "$name" <<<"$running" && continue
        printf 'dir\t  %s\t%s\n' "$(basename "$dir")" "$dir"
      done
    done
  } | fzf --reverse --prompt='session > ' --header='● running   (plain = project, starts a new session)' \
          --delimiter=$'\t' --with-nth=2 --tiebreak=index \
          --border=none --pointer='▶' --marker='✓' \
          --color='bg:#221f1d,fg:#f9f5d7,bg+:#3c3836,fg+:#f9f5d7,hl:#d8a657,hl+:#d8a657' \
          --color='prompt:#ea6962,pointer:#ea6962,marker:#a9b665,header:#7c6f64,info:#7c6f64,spinner:#7daea3,gutter:#221f1d'
) || exit 0

kind=$(cut -f1 <<<"$choice")
value=$(cut -f3 <<<"$choice")
if [ "$kind" = dir ]; then
  name=$(basename "$value" | tr '.:' '__')
  tmux has-session -t "=$name" 2>/dev/null || tmux new-session -d -s "$name" -c "$value"
else
  name=$value
fi
tmux switch-client -t "=$name"
