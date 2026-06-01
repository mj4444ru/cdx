# cdx — interactive directory picker
cdx() {
    local _cdx_tmp _cdx_dir _cdx_exit
    _cdx_tmp=$(mktemp /tmp/.cdx_XXXXXX)
    python3 ~/.local/bin/_cdx "$_cdx_tmp" "$@"
    _cdx_exit=$?
    _cdx_dir=$(cat "$_cdx_tmp" 2>/dev/null)
    rm -f "$_cdx_tmp"
    [ -n "$_cdx_dir" ] && cd "$_cdx_dir"
    return $_cdx_exit
}
