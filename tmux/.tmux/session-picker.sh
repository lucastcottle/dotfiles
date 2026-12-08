#!/usr/bin/env bash
# Fuzzy session picker: existing sessions + project dirs. Run inside a tmux popup.
# tmux server PATH can be minimal; add Homebrew (mac) dirs only where they exist
for d in /opt/homebrew/bin /usr/local/bin "$HOME/.local/bin"; do
  [ -d "$d" ] && case ":$PATH:" in *":$d:"*) ;; *) PATH="$d:$PATH" ;; esac
done
export PATH
current=$(tmux display-message -p '#S' 2>/dev/null)
choice=$(
  {
    tmux list-sessions -F 'session  #{session_name}' 2>/dev/null | grep -v "^session  ${current}$"
    for root in "$HOME/repos" "$HOME/repos-personal"; do
      [ -d "$root" ] && find "$root" -mindepth 1 -maxdepth 1 -type d ! -name '.*' -exec printf 'dir      %s\n' {} \;
    done
  } | fzf --reverse --prompt='session > ' --header='sessions + projects' \
          --with-nth=2.. --delimiter='  +' --nth=-1
) || exit 0

kind=${choice%% *}
target=$(echo "$choice" | sed -E 's/^[a-z]+ +//')
if [ "$kind" = dir ]; then
  name=$(basename "$target" | tr '.:' '__')
  tmux has-session -t "=$name" 2>/dev/null || tmux new-session -d -s "$name" -c "$target"
else
  name=$target
fi
tmux switch-client -t "=$name"
