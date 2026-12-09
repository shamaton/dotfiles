# init 出力はキャッシュして読み込む (_cache_eval は cache-eval.zsh で定義)
_cache_eval mise   mise activate zsh --shims
_cache_eval direnv direnv hook zsh

# direnv はプロンプト毎ではなく、ディレクトリ移動時と起動時のみ実行する
# (同じディレクトリで .envrc を編集したら `direnv reload` を実行)
if (( $+functions[_direnv_hook] )); then
  add-zsh-hook -d precmd _direnv_hook
  _direnv_hook
fi

export PATH="$PATH:$HOME/go/bin"
export PATH="$PATH:$HOME/.cargo/bin"

export GHQ_ROOT="$HOME/works"
export ABBR_USER_ABBREVIATIONS_FILE="$HOME/.config/my-zsh/abbreviations"
abbr load

alias ls='eza --icons --color=always --group-directories-first'
alias ccat='bat --color=always'
alias top='btop'
alias vim=nvim

source "${HOME}/.config/my-zsh/fzf.zsh"
source "${HOME}/.config/my-zsh/cdp.zsh"

if [[ -f "$HOME/.config/company/zsh/entry.zsh" ]]; then
  source "$HOME/.config/company/zsh/entry.zsh"
fi

