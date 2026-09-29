export EDITOR='vim'

# asdf
. "/opt/homebrew/opt/asdf/libexec/asdf.sh"

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# fbr - checkout git branch (including remote branches)
fbr() {
  local branches branch
  branches=$(git branch --all | grep -v HEAD) &&
  branch=$(echo "$branches" |
           fzf-tmux -d $(( 2 + $(wc -l <<< "$branches") )) +m) &&
  git checkout $(echo "$branch" | sed "s/.* //" | sed "s#remotes/[^/]*/##")
}

export PATH="$HOME/.local/bin:$PATH"

# Add homebrew to PATH
eval "$(/opt/homebrew/bin/brew shellenv)"

# Use postgres from homebrew
export PATH="/opt/homebrew/opt/postgresql@13/bin:$PATH"

# Use sqlite from homebrew
export PATH="/usr/local/opt/sqlite/bin:$PATH"

# Use python from brew
export PATH="/usr/local/opt/python/libexec/bin:$PATH"

# Include python executable in path
export PATH="/Users/ross/Library/Python/2.7/bin:$PATH"

# opencode
export PATH="/Users/ross/.opencode/bin:$PATH"

# Pi
export PATH="/Users/ross/.asdf/installs/nodejs/22.2.0/bin:$PATH"

parse_git_branch() {
  git branch --no-color 2> /dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/(\1)/'
}

setopt PROMPT_SUBST
PS1='%D{%H:%M:%S} %~%F{green}$(parse_git_branch)%f
$ '

if type brew &>/dev/null; then
  FPATH="$(brew --prefix)/share/zsh/site-functions:${FPATH}"
fi
autoload -Uz compinit && compinit

alias be='bundle exec'
alias r='bin/rails'
alias prettyjson="python -m json.tool"
alias do-that-thang="git checkout main && git pull --autostash --ff-only && bundle && be rake db:migrate && r log:clear"
alias start-driving="git fetch && git hard-reset"
alias git-purge-merged='git branch -d $(git branch --merged=main | grep -v main)'
alias wx="curl wttr.in/Fishers"
alias radar="open https://radar.weather.gov/?settings=v1_eyJhZ2VuZGEiOnsiaWQiOiJ3ZWF0aGVyIiwiY2VudGVyIjpbLTg2LjE1NSwzOS43NjZdLCJsb2NhdGlvbiI6Wy04Ni4xNSwzOS43NjddLCJ6b29tIjo3fSwiYW5pbWF0aW5nIjpmYWxzZSwiYmFzZSI6InN0YW5kYXJkIiwiYXJ0Y2MiOmZhbHNlLCJjb3VudHkiOmZhbHNlLCJjd2EiOmZhbHNlLCJyZmMiOmZhbHNlLCJzdGF0ZSI6ZmFsc2UsIm1lbnUiOnRydWUsInNob3J0RnVzZWRPbmx5IjpmYWxzZSwib3BhY2l0eSI6eyJhbGVydHMiOjAuOCwibG9jYWwiOjAuNiwibG9jYWxTdGF0aW9ucyI6MC44LCJuYXRpb25hbCI6MC42fX0%3D#/"

export ANDROID_HOME=/usr/local/opt/android-sdk

[ -f ~/.env.local ] && source ~/.env.local
