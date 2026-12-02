# --- prompt: same look as the zsh "archcraft" theme in openbox-tools/shell ---
# bash판 (zsh 없는 서버용, 예: ssh home = Ubuntu). openbox-tools/shell/archcraft-prompt.bash, README 참고
# HH:MM  <구름> 경로   (로컬의 폴더 아이콘 대신 구름 = 서버, 호스트 이름은 창 제목에만)  <git> 브랜치 ✓|✗ ❯
#   경로: git 저장소 안이면 저장소이름/하위경로, 밖이면 ~ 기준 경로(뒤 3단계까지)   (로컬에 Nerd Font 필요)
__ob_dir() {
    local top p pre='' IFS=/ n
    # 저장소 안 상대 경로로 계산 (--show-toplevel 은 링크를 푼 실제 경로라 $PWD 와 안 맞을 수 있음, 12-02)
    if p=$(git rev-parse --show-prefix 2>/dev/null); then
        p=${p%/}; top=${PWD%/"$p"}
        p="${top##*/}${p:+/$p}"
    else
        p=${PWD/#"$HOME"/\~}
        case $p in /*) pre=/; p=${p#/} ;; esac
        local -a a; set -f; a=($p); set +f; n=${#a[@]}
        if [ "$n" -gt 3 ]; then p="${a[*]:n-3}"; pre=''; fi
        p="$pre$p"
    fi
    p=${p//\\/\\\\}; p=${p//\$/\\\$}; p=${p//\`/\\\`}   # PS1 안에서 다시 풀리지 않게
    printf '%s' "$p"
}
__ob_prompt() {
    local r='\[\e[0m\]' git='' branch mark
    if branch=$(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null); then
        if [ -n "$(git status --porcelain 2>/dev/null | head -n1)" ]; then
            mark='\[\e[31m\]'$'\xef\x80\x8d'
        else
            mark='\[\e[32m\]'$'\xef\x80\x8c'
        fi
        git='\[\e[34m\]'$'\xef\x82\x9b'' \[\e[35m\]'"$branch $mark$r "
    fi
    PS1='\[\e]0;\u@\h: \w\a\]\[\e[31m\]\D{%H}\[\e[90m\]:\[\e[33m\]\D{%M}'"$r"' \[\e[35m\]'$'\xef\x83\x82'"$r"'  \[\e[36m\]'"$(__ob_dir)$r $git"'\[\e[34m\]❯'"$r "
}
case "$PROMPT_COMMAND" in *__ob_prompt*) ;; *) PROMPT_COMMAND="__ob_prompt${PROMPT_COMMAND:+; $PROMPT_COMMAND}" ;; esac
# --- end prompt ---
