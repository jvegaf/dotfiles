function cdd() {
  cd "$(ls -d -- */ | fzf)" || echo "Invalid directory"
}

function j() {
  fname=$(declare -f -F _z)

  [ -n "$fname" ] || source "$DOTLY_PATH/modules/z/z.sh"

  _z "$1"
}

function recent_dirs() {
  # This script depends on pushd. It works better with autopush enabled in ZSH
  escaped_home=$(echo $HOME | sed 's/\//\\\//g')
  selected=$(dirs -p | sort -u | fzf)

  cd "$(echo "$selected" | sed "s/\~/$escaped_home/")" || echo "Invalid directory"
}

quote_search_terms() {
  for term in "$@"; do
    echo "\"$term\" "
  done
}

function ww() {
  xdg-open "https://www.google.com/search?q=$(quote_search_terms "$@")"
}

function www() {
  xdg-open "https://$*"
}

function y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  yazi "$@" --cwd-file="$tmp"
  if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
    builtin cd -- "$cwd"
  fi
  rm -f -- "$tmp"
}

# Create a Tmux Dev Layout with editor, ai, and terminal
# Usage: tdl <c|cx|codex|other_ai> [<second_ai>]
function tdl() {
  [[ -z $1 ]] && {
    echo "Usage: tdl <c|cx|codex|other_ai> [<second_ai>]"
    return 1
  }
  [[ -z $TMUX ]] && {
    echo "You must start tmux to use tdl."
    return 1
  }

  local current_dir="${PWD}"
  local editor_pane ai_pane ai2_pane
  local ai="$1"
  local ai2="$2"

  # Use TMUX_PANE for the pane we're running in (stable even if active window changes)
  editor_pane="$TMUX_PANE"

  # Name the current window after the base directory name
  tmux rename-window -t "$editor_pane" "$(basename "$current_dir")"

  # Split window vertically - top 85%, bottom 15% (target editor pane explicitly)
  tmux split-window -v -p 15 -t "$editor_pane" -c "$current_dir"

  # Split editor pane horizontally - AI on right 30% (capture new pane ID directly)
  ai_pane=$(tmux split-window -h -p 30 -t "$editor_pane" -c "$current_dir" -P -F '#{pane_id}')

  # If second AI provided, split the AI pane vertically
  if [[ -n $ai2 ]]; then
    ai2_pane=$(tmux split-window -v -t "$ai_pane" -c "$current_dir" -P -F '#{pane_id}')
    tmux send-keys -t "$ai2_pane" "$ai2" C-m
  fi

  # Run ai in the right pane
  tmux send-keys -t "$ai_pane" "$ai" C-m

  # Run nvim in the left pane
  tmux send-keys -t "$editor_pane" "$EDITOR ." C-m

  # Select the nvim pane for focus
  tmux select-pane -t "$opencode_pane"
}

# Create a Tmux Dev Square layout with editor, diff watch, terminal, and opencode
# Usage: tds
function tds() {
  [[ -n $1 ]] && {
    echo "Usage: tds"
    return 1
  }
  [[ -z $TMUX ]] && {
    echo "You must start tmux to use tds."
    return 1
  }

  local current_dir="${PWD}"
  local editor_pane diff_pane terminal_pane opencode_pane

  editor_pane="$TMUX_PANE"

  tmux rename-window -t "$editor_pane" "$(basename "$current_dir")"

  terminal_pane=$(tmux split-window -v -p 50 -t "$editor_pane" -c "$current_dir" -P -F '#{pane_id}')
  diff_pane=$(tmux split-window -h -p 50 -t "$editor_pane" -c "$current_dir" -P -F '#{pane_id}')
  opencode_pane=$(tmux split-window -h -p 50 -t "$terminal_pane" -c "$current_dir" -P -F '#{pane_id}')

  tmux send-keys -t "$editor_pane" -l "nvim ."
  tmux send-keys -t "$editor_pane" C-m
  tmux send-keys -t "$diff_pane" -l "hunk diff --watch"
  tmux send-keys -t "$diff_pane" C-m
  tmux send-keys -t "$opencode_pane" -l "opencode"
  tmux send-keys -t "$opencode_pane" C-m

  tmux select-pane -t "$editor_pane"
}

# Create multiple tdl windows with one per subdirectory in the current directory
# Usage: tdlm <c|cx|codex|other_ai> [<second_ai>]
function tdlm() {
  [[ -z $1 ]] && {
    echo "Usage: tdlm <c|cx|codex|other_ai> [<second_ai>]"
    return 1
  }
  [[ -z $TMUX ]] && {
    echo "You must start tmux to use tdlm."
    return 1
  }

  local ai="$1"
  local ai2="$2"
  local base_dir="$PWD"
  local first=true

  # Rename the session to the current directory name (replace dots/colons which tmux disallows)
  tmux rename-session "$(basename "$base_dir" | tr '.:' '--')"

  for dir in "$base_dir"/*/; do
    [[ -d $dir ]] || continue
    local dirpath="${dir%/}"

    if $first; then
      # Reuse the current window for the first project
      tmux send-keys -t "$TMUX_PANE" "cd '$dirpath' && tdl $ai $ai2" C-m
      first=false
    else
      local pane_id=$(tmux new-window -c "$dirpath" -P -F '#{pane_id}')
      tmux send-keys -t "$pane_id" "tdl $ai $ai2" C-m
    fi
  done
}

# Create a multi-pane swarm layout with the same command started in each pane (great for AI)
# Usage: tsl <pane_count> <command>
function tsl() {
  [[ -z $1 || -z $2 ]] && {
    echo "Usage: tsl <pane_count> <command>"
    return 1
  }
  [[ -z $TMUX ]] && {
    echo "You must start tmux to use tsl."
    return 1
  }

  local count="$1"
  local cmd="$2"
  local current_dir="${PWD}"
  local -a panes

  tmux rename-window -t "$TMUX_PANE" "$(basename "$current_dir")"

  panes+=("$TMUX_PANE")

  while ((${#panes[@]} < count)); do
    local new_pane
    local split_target="${panes[-1]}"
    new_pane=$(tmux split-window -h -t "$split_target" -c "$current_dir" -P -F '#{pane_id}')
    panes+=("$new_pane")
    tmux select-layout -t "${panes[0]}" tiled
  done

  for pane in "${panes[@]}"; do
    tmux send-keys -t "$pane" "$cmd" C-m
  done

  tmux select-pane -t "${panes[0]}"
}

function gcls() {
  git clone "git@github.com:jvegaf/$1.git"
}


pretty_clients() {
  emulate -L zsh
  setopt localoptions ksharrays BASH_REMATCH

  local R=$'\033[0;31m' G=$'\033[0;32m' Y=$'\033[1;33m'
  local B=$'\033[0;34m' C=$'\033[0;36m' W=$'\033[1;37m' N=$'\033[0m'
  local output line key val
  local count=0 title='' class='' addr='' ws='' size='' pos='' pid='' floating=''
  local window_re='^Window[[:space:]]+([0-9a-fx]+)[[:space:]]*->[[:space:]]*(.*)$'
  local field_re='^[[:space:]]+([a-zA-Z_][a-zA-Z0-9_]*):[[:space:]]*(.*)$'

  if ! (( ${+commands[hyprctl]} )); then
    print -u2 -- "${R}Error: hyprctl no encontrado.${N}"
    return 1
  fi

  if ! output=$(command hyprctl clients 2>/dev/null); then
    print -u2 -- "${R}Error ejecutando hyprctl clients${N}"
    return 1
  fi

  if [[ -z $output ]]; then
    print -- "${Y}No hay ventanas abiertas.${N}"
    return 0
  fi

  _pretty_clients_flush() {
    (( count == 0 )) && return
    printf '%s╭─ Ventana #%d%s\n' "$W" "$count" "$N"
    printf '%s│ Título:   %s%s\n' "$C" "${title:-N/A}" "$N"
    printf '%s│ Clase:    %s%s\n' "$C" "${class:-N/A}" "$N"
    printf '%s│ Address:  %s%s%s\n' "$C" "$G" "${addr:-N/A}" "$N"
    printf '%s│ Workspace:%s %s%s\n' "$C" "$Y" "${ws:-N/A}" "$N"
    printf '%s│ Tamaño:   %s%s\n' "$C" "${size:-N/A}" "$N"
    printf '%s│ Posición: %s%s\n' "$C" "${pos:-N/A}" "$N"
    printf '%s│ PID:      %s%s%s\n' "$C" "$B" "${pid:-N/A}" "$N"
    printf '%s│ Floating: %s%s\n' "$C" "${floating:-N/A}" "$N"
    printf '%s╰──────────────────────────────%s\n' "$W" "$N"
  }

  while IFS= read -r line; do
    if [[ $line =~ $window_re ]]; then
      _pretty_clients_flush
      (( count++ ))
      addr=${BASH_REMATCH[1]}
      title=${BASH_REMATCH[2]}
      class='' ws='' size='' pos='' pid='' floating=''
    elif [[ $line =~ $field_re ]]; then
      key=${BASH_REMATCH[1]}
      val=${BASH_REMATCH[2]}
      val=${val%%[[:space:]]##}
      case $key in
        class) class=$val ;; workspace) ws=$val ;; at) pos=$val
        ;; size) size=$val ;; pid) pid=$val ;; floating) floating=$val ;;
      esac
    fi
  done <<< "$output"
  _pretty_clients_flush
  print -- "\n${G}Total de ventanas: ${W}${count}${N}"
  unfunction _pretty_clients_flush
}

mngClients() {
  mmsg get all-clients | jq -r '
    ["ID", "APP_ID", "TAG", "FLOAT", "FOCUS", "TITULO"],
    ["--", "------", "---", "-----", "-----", "------"],
    (.clients[] | [
      .id,
      .appid,
      (.tags | join(",")),
      .is_floating,
      .is_focused,
      .title
    ]) | @tsv' | column -ts $'\t'
}

checkVirus() {
  local current_dir="${PWD}"
  clamscan --recursive=yes --infected "${current_dir}"
}

gentleShellInstall() {
  PI_CODING_AGENT_DIR="${HOME}/.local/share/gentle-shell/install/agent" pi install "$@"
}

getYTsubs() {
  yt-dlp --skip-download --write-auto-subs --sub-langs "es" -o subs "$1"
  sed -e '/^WEBVTT/d' -e '/^Kind:/d' -e '/^Language:/d' -e '/-->/d' \
      -e 's/<[^>]*>//g' -e '/^[[:space:]]*$/d' subs.es.vtt | uniq > transcripcion.txt
  rm subs.es.vtt
}
