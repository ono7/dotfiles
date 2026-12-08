# vim: ft=zsh

# Disable flow control (Ctrl+S/Ctrl+Q)
stty -ixon 2>/dev/null

# NOTE(jlima): Use Zsh built-in $OSTYPE instead of forking $(uname -s)
case "$OSTYPE" in
    darwin*)
        export SSH_AUTH_SOCK="$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
        ;;
    linux*)
        export SSH_AUTH_SOCK="$HOME/.1password/agent.sock"
        ;;
esac


export GPG_TTY="/dev/tty"
export XDG_DATA_DIRS="/usr/local/share:/usr/share"
export GOROOT="${HOME}/.local/go"
export GOPATH="${HOME}/go"
export PATH="${GOROOT}/bin:${GOPATH}/bin:${PATH}"
export RIPGREP_CONFIG_PATH="$HOME/.ripgreprc"
export GOPRIVATE="github.com/ono7/utils,github.com/ono7/other"
# export KEYTIMEOUT=20
export KEYTIMEOUT=1
export PASSWORD_STORE_CHARACTER_SET='[:alnum:]!&%^@{}[]()'
export LANGUAGE=en_US.UTF-8
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
export CGO_ENABLED=0
export VIRTUAL_ENV_DISABLE_PROMPT=1
export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES
export MANWIDTH=999
export PRE_COMMIT_COLOR=never
export HISTORY_IGNORE="(ls|ls *|cat|cat *|*AWS*|*SECRET*|*SSHPASS*)"

# NOTE(jlima): Read /proc/version via Zsh parameter expansion instead of spawning grep
if [[ -r /proc/version && "$(</proc/version)" == *Microsoft* ]]; then
  export PATH="$HOME/.fzf/bin:$HOME/.local/bin:$HOME/.deno/bin:$HOME/local/bin:$GOPATH/bin:$HOME/.rd/bin:$HOME/.luarocks/bin:$HOME/.npm-packages/bin:$HOME/local/node/bin:$HOME/local/yarn/bin:$HOME/bin:/usr/local/bin:/usr/local/share/dotnet:/usr/lib/cargo/bin:$HOME/.cargo/bin:$PATH"
elif [[ "$OSTYPE" == darwin* ]]; then
  export PATH="$HOME/.local/bin:$HOME/.fzf/bin:$HOME/.deno/bin:$HOME/local/bin:/opt/homebrew/sbin:/usr/local/sbin:/opt/homebrew/opt/grep/libexec/gnubin:/opt/homebrew/opt/gnu-sed/libexec/gnubin:$GOPATH/bin:$HOME/.rd/bin:$HOME/.luarocks/bin:/opt/homebrew/bin:$HOME/.npm-packages/bin:$HOME/local/node/bin:$HOME/local/yarn/bin:$HOME/bin:/usr/local/bin:/usr/lib/cargo/bin:$HOME/.cargo/bin:$PATH"
  export FPATH="/opt/homebrew/share/zsh/site-functions:${FPATH}"
  export NEOVIDE_FRAME="transparent"
  ulimit -n 10240
else
  export PATH="$HOME/.local/bin:$HOME/.npm-global/bin:$HOME/.fzf/bin:$HOME/.deno/bin:$HOME/local/bin:$GOPATH/bin:$HOME/.rd/bin:$HOME/.luarocks/bin:$HOME/.npm-packages/bin:$HOME/local/node/bin:$HOME/local/yarn/bin:$HOME/bin:/usr/local/bin:/usr/local/share/dotnet:/usr/lib/cargo/bin:$HOME/.cargo/bin:$PATH"
  export NVD_BACKEND=direct
  export MOZ_ENABLE_WAYLAND=1
fi
export PATH="$HOME/.npm-global/bin:$HOME/.cache/lm-studio/bin:$PATH"
typeset -U path PATH

export EDITOR=nvim

# --- SHELL OPTIONS & HISTORY ---
setopt NO_BEEP NO_HUP NONOMATCH NOTIFY INTERACTIVE_COMMENTS
setopt AUTO_PUSHD PUSHD_SILENT PUSHD_TO_HOME PUSHD_IGNORE_DUPS PUSHD_MINUS AUTO_CD
setopt EXTENDED_HISTORY SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_SAVE_NO_DUPS HIST_FIND_NO_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS
setopt MENU_COMPLETE AUTO_LIST COMBINING_CHARS PROMPT_SP COMPLETE_IN_WORD ALWAYS_TO_END
setopt extended_glob glob_complete no_case_glob numeric_glob_sort
unsetopt LIST_AMBIGUOUS

DIRSTACKSIZE=9
export HISTFILE="$HOME/.zsh_history"
export HISTSIZE=100000
export SAVEHIST=100000
PROMPT_EOL_MARK=""
unset zle_bracketed_paste

# --- FAST CACHED COMPINIT ---
# NOTE(jlima): Only rebuild .zcompdump once every 24h; use -C (skip audit/scan) otherwise
autoload -Uz compinit
setopt extended_glob
local dump="${ZDOTDIR:-$HOME}/.zcompdump"
if [[ -n "$dump"(#qNmh+24) || ! -f "$dump" ]]; then
  compinit -d "$dump"
else
  compinit -C -d "$dump"
fi

export LS_COLORS="di=34:ow=34:tw=34:st=34:ln=36:ex=32:so=35:pi=33:bd=33;01:cd=33;01:*.tar=31:*.gz=31:*.zip=31"

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' verbose yes
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'
zstyle ':completion:*:messages' format '%F{purple}-- %d --%f'
zstyle ':completion:*:warnings' format '%F{red}-- No matches found --%f'

zmodload zsh/complist


# --- ALIASES ---
# Global directory traversal
alias -g ...='../..'
alias -g ....='../../..'
alias -g .....='../../../..'
alias -g ......='../../../../..'

alias grep='grep --color=auto'
alias egrep='egrep --color=auto'
alias fgrep='fgrep --color=auto'

# Directory movement
alias -- -='cd -'
alias 0='cd -0'
alias 1='cd -1'
alias 2='cd -2'
alias 3='cd -3'
alias 4='cd -4'
alias 5='cd -5'
alias 6='cd -6'
alias 7='cd -7'
alias 8='cd -8'
alias 9='cd -9'

f() {
  local dir
  dir=$(fd --type d --hidden --exclude .git --exclude node_modules --exclude .cache --exclude .npm --exclude .venv | fzf) && cd "$dir"
}

# Editors & Fallback
if command -v nvim >/dev/null 2>&1; then
  alias vim='nvim -n'
fi
alias vio="$HOME/.local/vim/bin/vim"
# alias vil='vim -u NORC'

alias vil='nvim -c "normal '\''0" -c "bn" -c "bd"'

# alias vl='nvim -c "normal '\''0" -c "bn" -c "bd"'
# alias n="/Applications/Neovide.app/Contents/MacOS/neovide --fork"
# alias nv="/Applications/Neovide.app/Contents/MacOS/neovide"
# NOTE(jlima): Pass explicit config directly through Neovide argument separator

nv() {
  neovide --fork "$@"
}

n () {
    neovide --fork "$@"
}

# vi () {
#     neovide --fork "$@" -- -u "$HOME/.dotfiles/vim/.vimrc_min.lua"
# }

vi() {
  local v_title=""
  if [ -n "${VIRTUAL_ENV_PROMPT}" ]; then
    v_title="VENV: ${VIRTUAL_ENV_PROMPT}"
  fi

  neovide --fork "$@" -- -c "set title" -c "let &titlestring='${v_title}'"
}

vl() {
  neovide --fork "$@" -- -c 'normal! '\''0'
}

export LS_COLORS="${LS_COLORS}:ow=01;34:tw=01;34:st=01;34:"

# File listing (eza / ls)
# if command -v eza >/dev/null 2>&1; then
#   alias ls="eza --icons auto"
#   alias ll="eza -lh --git --icons auto --group-directories-first"
#   alias la="eza -lah --git --icons auto --group-directories-first"
#   alias lt="eza --tree --level=2 --icons auto"
# else
#   alias ll="ls -lh"
#   alias la="ls -lah"
# fi

# -------------------------------------------------------------------
# File Listing (GNU ls / BSD ls cross-platform configuration)
# -------------------------------------------------------------------

# Determine the binary for GNU ls
if command -v gls >/dev/null 2>&1; then
  _ls_bin="gls"
elif ls --version >/dev/null 2>&1; then
  _ls_bin="ls"
else
  _ls_bin=""
fi

if [[ -n "$_ls_bin" ]]; then
  # GNU ls options:
  # -h: Human-readable sizes (K, M, G)
  # -v: Natural sorting of version/build numbers (e.g., file1, file2, file10)
  # --group-directories-first: Group folders ahead of files
  # --time-style: Consistent, ISO-like date formatting
  alias ls="${_ls_bin} --color=auto"
  alias ll="${_ls_bin} --color=auto -lhv --group-directories-first --time-style='+%Y-%m-%d %H:%M'"
  alias la="${_ls_bin} --color=auto -lahv --group-directories-first --time-style='+%Y-%m-%d %H:%M'"
  alias lk="${_ls_bin} --color=auto -lhvS --group-directories-first" # Sort by size (largest first)
  alias lt="${_ls_bin} --color=auto -lhvt --group-directories-first" # Sort by modification time (newest first)
else
  # Native macOS / BSD fallback
  export CLICOLOR=1
  export LSCOLORS="GxFxCxDxBxegedabagaced"
  alias ls="ls"
  alias ll="ls -lh"
  alias la="ls -lah"
  alias lk="ls -lhS"
  alias lt="ls -lht"
fi

unset _ls_bin

# Clipboard
if command -v pbcopy &>/dev/null; then
  alias c="pbcopy"
elif command -v wl-copy &>/dev/null; then
  alias c="wl-copy"
elif command -v xclip &>/dev/null; then
  alias c="xclip -selection clipboard"
fi

# General utilities
alias clear="clear -x"
alias less="less -R"
alias l="less -R"
alias xargs="xargs "
alias ts='date +%Y%m%d-%H%M%S'
alias tree="tree -a -I '*.pyc|__pycache__|venv|.git'"
alias rgl="rg -M 0"
alias grepl="grep --line-buffered"

# Git aliases
alias gs='git status --untracked-files=all --short'
alias gd='git diff'
alias gds='git diff --staged'
alias gf='git fetch --all'
alias gfh="git log --follow -p"
alias gr='git reflog'
alias gl='git log --color --graph --pretty=format:"%C(red)%h%Creset %s %C(dim white) ⌚%Creset %C(green)%cr%Creset %C(dim white)👤%Creset %C(cyan)%an%Creset %C(yellow)%d%Creset" --abbrev-commit --stat'
alias glb="git for-each-ref --sort=-committerdate refs/heads/ --format='%(HEAD) %(color:yellow)%(refname:short)%(color:reset) - %(color:green)(%(committerdate:relative))%(color:reset) %(contents:subject)'"
alias gwl='git worktree list'
alias gwr='git worktree remove'

# DevOps, Infrastructure & Tools
alias k='kubectl '
alias tf='terraform'
alias pb="ansible-playbook "
alias dc="docker compose "
alias dockerps='docker ps --format "table {{.ID}}\t{{.Names}}\t{{.Image}}\t{{.State}}\t{{.Status}}"'
alias sshe='sshpass -e ssh '
alias ssh='TERM=xterm-256color ssh '

# Development & REPLs
alias god='go build -gcflags="all=-N -l"'
alias pret="prettier --parser "
alias aider="aider --no-auto-commits --dark-mode"
alias rlwrap='rlwrap --always-readline'
alias sqlite3='rlwrap sqlite3'
alias sqlite='rlwrap sqlite'

# --- DIRECTORY STACK & SESSIONS ---
chpwd() {
  print -l $PWD ${(u)dirstack} >~/.zdirs
}

if [[ -f ~/.zdirs ]]; then
  dirstack=(${(f)"$(<~/.zdirs)"})
  [[ -d $dirstack[1] ]] && cd $dirstack[1] && cd $OLDPWD
fi

vls() {
  local sessions_dir="$HOME/vim/sessions"
  local project_name=$(basename "$PWD")
  local session_file="$sessions_dir/${project_name}.vim"
  if [[ -f "$session_file" ]]; then
    echo "Loading session for $project_name..."
    nvim -S "$session_file"
  else
    nvim -c "normal '0" -c "bn" -c "bd"
  fi
}

# --- GIT & DOTFILES FUNCTIONS ---
_cdr() { cd "$(git rev-parse --show-toplevel 2>/dev/null || echo .)" }
alias cdr=_cdr

fixgit() { git config remote.origin.fetch "+refs/heads/*:refs/remotes/origin/*" }

dotp() {
  local my_dir=$PWD
  echo "$HOME/.dotfiles"
  cd ~/.dotfiles || return
  git pull
  git stat
  echo "$HOME/.config/nvim"
  cd ~/.config/nvim || return
  git pull
  git stat
  cd "$my_dir" || return
}

# NOTE(jlima): Commit and sync dotfiles with custom or default message
_sync_repo() {
  local repo_path="$1"
  local msg="$2"

  echo "$repo_path"
  # NOTE(jlima): Subshell isolates directory transitions and local error scopes
  (
    cd "$repo_path" || exit 1
    git pull || exit 1
    git add .

    # NOTE(jlima): Allow clean working trees to proceed without failing the push step
    if ! git diff --cached --quiet; then
      git commit -m "$msg" || exit 1
    fi

    git push || exit 1
  )
}

dotc() {
  local msg="${*:-updates}"
  local exit_status=0

  _sync_repo "$HOME/.dotfiles" "$msg" || exit_status=1
  _sync_repo "$HOME/.config/nvim" "$msg" || exit_status=1

  # NOTE(jlima): Surface non-zero exit status if any target repository failed
  return "$exit_status"
}

dots() {
  local my_dir=$PWD

  echo "$HOME/.dotfiles"
  cd "$HOME/.dotfiles" || return
  git status --untracked-files=all --short
  cd "$my_dir" || return
  echo "$HOME/.config/nvim"
  cd "$HOME/.config/nvim" || return
  git status --untracked-files=all --short
  cd "$my_dir" || return
}

gc() {
  git add -p
  git commit
  git push
}

gp() {
  printf '\n********* %s ********\n\n' "checking for updates"
  git pull
  printf '\n********* %s ********\n\n' "pushing pending changes"
  git push
  if [ -n "$PROJECT_ID" ]; then
    printf '\n********* %s ********\n\n' "updating project..."
    [ -f ~/aap-project-update.sh ] && bash -c ~/aap-project-update.sh
  fi
}

ga() {
  local mydir=$PWD
  local untracked_files
  untracked_files=$(git status --porcelain 2>/dev/null | grep '^??' | cut -c4-)
  if [ -n "$untracked_files" ]; then
    echo "Untracked files detected:\n$untracked_files\n"
    echo -n "Do you want to add all untracked files? (y/n) "
    read -r user_input
    if [[ $user_input =~ ^[Yy]$ ]]; then
      _cdr
      git add -A
      cd "$mydir" || return
      echo "Added all untracked files."
    fi
  fi

  if [ $# -eq 0 ]; then
    git add -p
  else
    git add "$@"
  fi
  git commit
}

gac() {
  if [ $# -eq 0 ]; then
    git add -p
  else
    git add "$@"
  fi
  git commit
}

gco() {
  git checkout "$@"
}

gb() {
  git checkout "$(git branch -a | fzf)"
}

gw() {
  if [ $# -eq 0 ]; then
    git worktree list
  else
    git worktree "$@"
  fi
}

gwa() {
  git worktree add "$@"
}

ginit() {
  [ -f ./config ] && git config remote.origin.fetch "+refs/heads/*:refs/remotes/origin/*" && echo "fixed bare repo..." && return
  git init "$@"
  [ ! -f .gitignore ] && cp ~/.dotfiles/git/.gitignore .gitignore
  [ ! -f .pre-commit-config.yaml ] && cp ~/.dotfiles/templates/.pre-commit-config.yaml .pre-commit-config.yaml
  [ ! -f .envrc ] && cp ~/.dotfiles/templates/.envrc .envrc
  if command -v uvx >/dev/null 2>&1; then
    uvx pre-commit install -f
  elif command -v pre-commit >/dev/null 2>&1; then
    pre-commit install -f
  fi
}

mktag() {
  [ -z "$1" ] && echo "Please provide a tag name" && return 1
  git tag -a "$1" -m "$*"
  git push origin "$1"
}

rmtag() {
  [ -z "$1" ] && echo "Please provide a tag name" && return 1
  git tag -d "$1"
  git push --delete origin "$1"
}

release() {
  git for-each-ref --format="%(refname:short) (%(creatordate:short)): %(contents:subject)%0a%(contents:body)" refs/tags
}

gitlog() {
  git log --oneline --graph --decorate --simplify-by-decoration --color --date=local --pretty=format:'%C(auto) %h %d %C(reset)%s (%C(cyan)%ad %ae%C(reset))' "$@"
}

jira() {
  local my_dir=$PWD
  _cdr
  git add .
  local jira_id
  jira_id=$(git branch --show-current | grep -Eio "ntwk\-[0-9]{1,20}")
  local f
  f=$(git status --porcelain | cut -c4- | head -n 4)
  local more_changes
  more_changes=$(git status --porcelain | sed -n 5p)
  [ -n "$more_changes" ] && f="$f ..."
  if [ -z "$1" ]; then
    git commit -m "$jira_id updates to -> ${f//$'\n'/ }"
  else
    local comment="$*"
    git commit -m "$jira_id $comment -> ${f//$'\n'/ }"
  fi
  cd "$my_dir" || return
}

gitm() {
  local files=(${(f)"$(git ls-files --modified --others --exclude-standard)"})
  (( ${#files} )) && $EDITOR "${files[@]}" "$@"
}

vimgd() {
  if [ $# -eq 2 ]; then
    local ref=${1}
    local gitrelfp=${2}
    local gitfullfp
    gitfullfp=$(git ls-files --full-name "$gitrelfp")
    local fname
    fname=$(basename "$gitrelfp")
    local tmpfname="/tmp/$(sed 's/\//-/g' <<<"$ref")-$fname"
    git show "$ref:$gitfullfp" > "$tmpfname"
    vim -d "$tmpfname" "$gitrelfp" -c "setlocal nomodifiable"
  else
    echo "usage: vimgd <ref|branch|commit> <relative-file-path>"
  fi
}

# --- PYTHON, DEVELOPMENT & AUTOMATION FUNCTIONS ---
mkproject() {
  if [ -z "$1" ]; then
    echo "Usage: mkproject <project-name> [python-version]"
    return 1
  fi
  mkdir -p "$1" && cd "$1" || return 1
  cp -a ~/.dotfiles/templates/. .
  if [ -n "$2" ]; then
    uv init --python "$2"
    uv venv --python "$2"
  fi
  ginit
  direnv allow
}

va() {
  deactivate 2>/dev/null || true
  if [[ -d .venv ]]; then
    source .venv/bin/activate 2>/dev/null
  elif [[ -d $(git rev-parse --show-toplevel 2>/dev/null)/.venv ]]; then
    source "$(git rev-parse --show-toplevel)/.venv/bin/activate"
  else
    echo "no python env found.."
    return 1
  fi
  echo "$(which python3)"
}

vd() {
  deactivate && echo ".venv deactivated.."
}

vc() {
  deactivate 2>/dev/null
  echo "use: vc --python 3.11.9"
  uv venv --seed --python-preference managed "$@" && va
}

poetry_shell() {
  deactivate 2>/dev/null
  . "$(dirname "$(poetry run which python)")/activate"
  which python
}

uv_poetry_install() {
  uv pip install --no-deps -r <(POETRY_WARNINGS_EXPORT=false poetry export --without-hashes --with dev -f requirements.txt)
  poetry install --only-root
}

mkrole() {
  local dir1="$*"
  local mydir="roles/${dir1// /_}"
  if [ -d "$mydir" ]; then
    echo "role $mydir already exists :("
    return 1
  fi
  echo "creating ansible role -> $mydir"
  for d in defaults files handlers meta tasks templates tests vars; do
    mkdir -p "$mydir/$d"
    echo "created $mydir/$d (dir)"
  done
  for f in defaults handlers tasks meta vars; do
    if [ ! -f "$mydir/$f/main.yml" ]; then
      echo '---' >> "$mydir/$f/main.yml"
      echo "created $mydir/$f/main.yml (file)"
    fi
  done
  echo "done!"
}

golinux() {
  [ -z "$1" ] && printf "builds go binary for linux\nUse: golinux -o app main.go\n" && return
  env GOOS=linux GOARCH=amd64 go build "$@"
}

runner() {
  if ! command -v nodemon &>/dev/null; then
    npm install -g nodemon
  fi
  if [ $# -lt 2 ]; then
    echo "Examples:"
    echo "runner go run main.go"
    echo "runner python -m flask.run"
    return
  fi
  nodemon --exec "$@" --signal SIGTERM
}

# --- NAVIGATION, TERMINAL & SYSTEM FUNCTIONS ---
cdf() {
  local file
  file=$(fd --type f | fzf --preview 'head -100 {}') && cd "$(dirname "$file")"
}

_d() {
  _cdr
  cd "$(fd -td -HI --exclude '.git' --exclude '__pycache__' . | fzf)"
}

fcd() {
  local dir
  dir=$(find "${1:-.}" -path '*/\.*' -prune -o -type d -print 2>/dev/null | fzf +m) && cd "$dir"
}

d() {
  if [ -n "$1" ]; then
    dirs "$@"
  else
    dirs -v | head -n 10
  fi
}

take() {
  [ -z "$1" ] && echo "Please provide an argument" && return 1
  local dir="$*"
  mkdir -p "${dir// /-}"
  cd "${dir// /-}" || return
}

# vs() {
#   if [[ -n "$NVIM" ]]; then
#     nvim --clean --server "$NVIM" --remote-send '<C-\><C-n><C-w>p<C-/>:lua require("fzf-lua").files({cwd=[['"$PWD"']]})<CR>'
#   else
#     local file
#     file="$(fd --type f -E .git | fzf --height 30% --reverse --border)"
#     [[ -n "$file" ]] && nvim "$file"
#   fi
# }

vs() {
  local file
  file="$(fd --type f -E .git --absolute-path | fzf --height 30% --reverse --border)" || return
  if [[ -n "$file" ]]; then
    printf '%s' "$file" | c
  fi
}

toggle() { fg %nvim }

ta() {
  if ! command -v tmux &>/dev/null; then
    echo "Error: tmux is not installed."
    return 1
  fi
  local SESSION_NAME="${1:-develop}"
  if [ -n "$TMUX" ]; then
    if [ -n "$1" ]; then
      tmux detach-client -E "tmux new-session -A -s '$SESSION_NAME'"
    else
      return 0
    fi
  else
    tmux new-session -A -s "$SESSION_NAME"
  fi
}

tmux_log() {
  tmux capture-pane -S - \; save-buffer ~/tmux_log.txt
}

wrap() {
  local port="${1:-4444}"
  socat READLINE,history="$HOME/.pdb_history" "TCP:127.0.0.1:$port"
}

ct() {
  local wd=$PWD
  _cdr
  ctags -R --exclude="@$HOME/.ctagsignore"
  cd "$wd" || return
}

a() {
  awk -v field="${1:-1}" '{print $field}'
}

mem() {
  [ -z "$1" ] && echo "shows memory used by PID, enter a PID" && return
  ps -o rss= -p "$1" | awk '{ hr=$1/1024; printf "%13.2f Mb\n",hr }' | tr -d ' '
}

jsondiff() {
  delta <(jq --sort-keys . "$1") <(jq --sort-keys . "$2")
}

brewit() {
  brew update &&
    brew upgrade &&
    brew autoremove &&
    brew cleanup -s &&
    brew doctor
}

extract() {
  if [ -f "$1" ]; then
    case "$1" in
      *.tar.bz2) tar vxjf "$1" ;;
      *.tar.gz)  tar vxzf "$1" ;;
      *.bz2)      bunzip2 "$1" ;;
      *.rar)      unrar x "$1" ;;
      *.gz)       gunzip "$1" ;;
      *.tar)      tar vxf "$1" ;;
      *.tbz2)     tar vxjf "$1" ;;
      *.tgz)      tar vxzf "$1" ;;
      *.zip)      unzip "$1" ;;
      *.Z)        uncompress "$1" ;;
      *.7z)       7z x "$1" ;;
      *)          echo "'$1' cannot be extracted via extract()" ;;
    esac
  else
    echo "'$1' is not a valid file"
  fi
}

fpass() {
  local password edit=0 clipboard=0
  while getopts "ec" opt; do
    case $opt in
      e) edit=1 ;;
      c) clipboard=1 ;;
      \?)
        echo "Usage: fpass [-e] [-c]" >&2
        return 1
        ;;
    esac
  done
  password=$(find ~/.password-store -name "*.gpg" |
    sed -E 's,(.*)\.password-store/(.*)\.gpg,\2,' |
    fzf +m)
  if [[ -n "$password" ]]; then
    if [[ $edit -eq 1 ]]; then
      pass edit "$password"
    elif [[ $clipboard -eq 1 ]]; then
      pass -c "$password"
    else
      SSHPASS=$(pass show "$password" | head -n1)
      export SSHPASS
    fi
  fi
}

gpg_delete_key() {
  [ -z "$1" ] && echo "no key provided" && return
  echo "Deleting secret key..."
  gpg --delete-secret-key "$1"
  echo "Deleting public key..."
  gpg --delete-key "$1"
}

gpg_backup() {
  gpg --list-keys --keyid-format SHORT
  [ -z "$1" ] && echo "provide a key.." && return
  gpg --export-secret-keys --armor "${1}" > private.key
  gpg --export --armor "${1}" > public.key
  echo "gpg --import private.key"
  echo "gpg --import public.key"
  echo "# set trust level"
  echo "gpg --edit-key YOUR_KEY_ID"
}

mycolors() {
  for i in {0..15}; do
    echo "$(tput setaf "$i")Color $i: ████████$(tput sgr0) ($(tput setaf "$i")■■■■■■■■$(tput sgr0))"
  done
}


# leave this here, its used for darker colorthemes
# export FZF_DEFAULT_OPTS='
# --height 40%
# --border=rounded
# --color=bg+:#252a3e,bg:-1,spinner:#f5c2e7,hl:#a6e3a1
# --color=fg:#D6CFC7,header:#94e2d5,info:#f9e2af,pointer:#f38ba8
# --color=marker:#a6e3a1,fg+:-1,prompt:#cba6f7,hl+:#a6e3a1
# --color=border:#6c7086,separator:#45475a,scrollbar:#585b70'

export FZF_DEFAULT_OPTS='
--height 40%
--border=rounded
--color=bg:-1,bg+:#D5CFC4,fg:#38414D,fg+:#38414D
--color=hl:#B85C38,hl+:#B85C38,info:#996E14,prompt:#3B6EA8
--color=pointer:#C4434B,marker:#4A7A59,spinner:#2D7D8A,header:#3B6EA8
--color=border:#A9B3C1,separator:#E6E2DA,scrollbar:#7B8A9C'

if command -v fd &>/dev/null; then
  export FD_CMD='fd -I --type f --exclude ".git" --exclude "__pycache__" --exclude ".collections" --follow --hidden'
  export FZF_DEFAULT_COMMAND="$FD_CMD"
  export FZF_ALT_C_COMMAND='fd -I --type d --exclude ".git" --exclude "__pycache__" --exclude ".collections" --follow --hidden'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
fi

_cached_eval() {
  local name="$1"
  shift
  local bin_path="${commands[$name]}"
  [[ -z "$bin_path" ]] && return

  local cache_dir="${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
  local cache_file="$cache_dir/${name}.zsh"

  if [[ ! -f "$cache_file" || "$bin_path" -nt "$cache_file" ]]; then
    mkdir -p "$cache_dir"
    "$bin_path" "$@" >| "$cache_file"
  fi
  source "$cache_file"
}

# --- INTERACTIVE-ONLY EXTENSIONS & PROMPT ---
if [[ -o interactive ]]; then
  if [ ! -d ~/.zsh/zsh-autosuggestions ]; then
    git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh/zsh-autosuggestions
  fi
  [ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
  [ -f ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh ] && source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
  # command -v zoxide &>/dev/null && eval "$(zoxide init zsh)"
  # command -v direnv &>/dev/null && eval "$(direnv hook zsh)"
  # command -v starship &>/dev/null && eval "$(starship init zsh)"
  _cached_eval zoxide init zsh
  _cached_eval direnv hook zsh
  _cached_eval starship init zsh
fi

# --- KEYBINDINGS & FZF CONFIGURATION ---
bindkey -e
bindkey ' ' magic-space
bindkey "^O" accept-line-and-down-history
bindkey '^K' kill-line
bindkey '^R' history-incremental-search-backward
bindkey "^@" fzf-history-widget
bindkey "^T" fzf-file-widget
# NOTE(jlima): Bind Shift+Tab (kcbt / ^[[Z) to reverse-cycle in both normal ZLE and menuselect keymaps
# just use c-p or c-n to move around completion in zsh
# bindkey "${terminfo[kcbt]:-^[[Z}" reverse-menu-complete
# bindkey -M menuselect "${terminfo[kcbt]:-^[[Z}" reverse-menu-complete

# remove control+t (fzf)
bindkey -r '^T'

# NOTE(jlima): Force steady block cursor (\e[2 q) on every prompt redraw to
# counteract TUI apps (like hunk) that emit blinking DECSCUSR sequences on exit.
_reset_cursor_steady() {
  printf '\e[2 q'
}
autoload -Uz add-zsh-hook
add-zsh-hook precmd _reset_cursor_steady


# Added by Antigravity CLI installer
export PATH="/Users/jlima/.local/bin:$PATH"

# NOTE(jlima): Toggles AirDrop discoverability, DisableAirDrop flag, AWDL interface, and reloads daemons so receiving options and visibility update cleanly.
alias airdrop-on='defaults delete com.apple.sharingd DiscoverableMode 2>/dev/null; defaults delete com.apple.NetworkBrowser DisableAirDrop 2>/dev/null; sudo ifconfig awdl0 up; killall sharingd rapportd cfprefsd Finder 2>/dev/null || true'
alias airdrop-off='defaults write com.apple.sharingd DiscoverableMode -string "Off"; defaults write com.apple.NetworkBrowser DisableAirDrop -bool true; sudo ifconfig awdl0 down; killall sharingd rapportd cfprefsd Finder 2>/dev/null || true'
