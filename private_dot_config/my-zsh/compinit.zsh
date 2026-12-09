# compinit を 1 日 1 回だけ完全チェックし、それ以外はキャッシュ (.zcompdump) を使う
autoload -Uz compinit
_zcompdump="${ZSH_CACHE_DIR}/.zcompdump"
_zcompdump_old=( ${_zcompdump}(N.mh+24) )
if [[ ! -f $_zcompdump || ${#_zcompdump_old} -gt 0 ]]; then
  compinit -d "$_zcompdump"
else
  compinit -C -d "$_zcompdump"
fi
unset _zcompdump _zcompdump_old
