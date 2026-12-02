# Default OMZ theme for Archcraft
# (12-02 바꿈: 저장소 안 경로·끝 표시 ❯ — 설치는 shell/install.sh 가 ~/.oh-my-zsh/custom/themes 로 복사)
#   폴더: git 저장소 안이면 저장소이름/하위경로, 밖이면 ~ 기준 경로(뒤 3단계까지)
#   git: 아이콘 + 브랜치 + 깨끗함/바뀜 표시,  끝 표시 ❯

_ac_dir() {
    local pre top d
    # 저장소 안 상대 경로로 계산 (--show-toplevel 은 링크를 푼 실제 경로라 $PWD 와 안 맞을 수 있음, 12-02)
    if pre=$(git rev-parse --show-prefix 2>/dev/null); then
        pre=${pre%/}; top=${PWD%/$pre}
        d="${top:t}${pre:+/$pre}"
    else
        d="${(%):-%3~}"
    fi
    print -r -- "${d//\%/%%}"
}

# red HH · gray : · yellow MM · lime folder icon
PROMPT='%F{red}%D{%H}%f%F{8}:%f%F{yellow}%D{%M}%f %F{10}%f  %F{cyan}$(_ac_dir)%f $(git_prompt_info)%F{blue}❯%f '

ZSH_THEME_GIT_PROMPT_PREFIX="%F{blue} %F{magenta}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%f "
ZSH_THEME_GIT_PROMPT_DIRTY=" %F{red}"
ZSH_THEME_GIT_PROMPT_CLEAN=" %F{green}"
