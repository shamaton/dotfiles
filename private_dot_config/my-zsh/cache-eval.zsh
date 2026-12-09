# 外部コマンドの init 出力をキャッシュして source する (Windows でのプロセス起動を減らす)
#
#   _cache_eval <name> <command> [args...]
#
# 次のいずれかでキャッシュを再生成する:
#   - キャッシュが無い
#   - コマンドのパスが生成時と異なる (インストール方法を変えた)
#   - コマンド本体 (または shim) がキャッシュより新しい (アップデートされた)
#   - ~/.zshrc がキャッシュより新しい
# 手動で作り直す場合: zsh-clear-cache

_cache_eval_dir="${ZSH_CACHE_DIR}/eval"
[[ -d $_cache_eval_dir ]] || mkdir -p "$_cache_eval_dir"

#   -x <pattern> : 出力のうち pattern を含む行をキャッシュから除外する
function _cache_eval() {
  local exclude=
  if [[ $1 == -x ]]; then exclude=$2; shift 2; fi
  local name=$1; shift
  local cache="$_cache_eval_dir/$name.zsh"
  local bin=${commands[$1]}
  [[ -n $bin ]] || return 1

  # 1 行目に生成時のコマンドパスを記録し、パスが変わったら (インストール方法の変更など) 再生成する
  local header="# bin: $bin" first=
  [[ -s $cache ]] && read -r first < "$cache"

  if [[ $first != "$header" || $bin -nt $cache || ${ZDOTDIR:-$HOME}/.zshrc -nt $cache ]]; then
    local out
    out=$("$@" 2>/dev/null) || return 1
    if [[ -n $exclude ]]; then
      local -a lines=("${(@f)out}")
      out=${(F)${(@)lines:#*${exclude}*}}
    fi
    print -r -- "$header"$'\n'"$out" >| "$cache"
    zcompile -R "$cache" 2>/dev/null
  fi
  source "$cache"
}

function zsh-clear-cache() {
  rm -f "$_cache_eval_dir"/*.zsh(N) "$_cache_eval_dir"/*.zwc(N)
  print "キャッシュを削除しました。exec zsh で再読み込みしてください。"
}
