if status is-interactive
    # Commands to run in interactive sessions can go here
end

set fish_greeting

alias zel zellij
alias rm trash-put

function fish_prompt --description 'Patrick Forge prompt'
    set -l last_status $status

    # Colors (Patrick Forge: ink, cream, acid, coral)
    set -l c_user    (set_color f4f0e8)      # cream
    set -l c_host    (set_color 8a9a92)      # muted sage
    set -l c_cwd     (set_color d9f95b)      # acid
    set -l c_git     (set_color ff765f)      # coral
    set -l c_ok      (set_color d9f95b)      # acid
    set -l c_err     (set_color ff765f)      # coral
    set -l c_symbol  (set_color d9f95b)      # acid
    set -l c_time    (set_color 8a9a92)      # muted sage
    set -l c_normal  (set_color normal)

    # Timestamp
    printf '%s%s%s ' $c_time (date "+%H:%M:%S") $c_normal

    # User@host
    printf '%s%s%s@%s%s ' $c_user $USER $c_normal $c_host (hostname | cut -d. -f1) $c_normal

    # Directory
    printf '%s%s%s ' $c_cwd (prompt_pwd) $c_normal

    # Git branch/status (coral)
    if git -C . rev-parse HEAD >/dev/null 2>&1
        set -l git_status (__fish_git_prompt '%s')
        printf '%s%s%s ' $c_git $git_status $c_normal
    end

    # Status indicator
    if test $last_status -ne 0
        printf '%s✘%s ' $c_err $c_normal
    else
        printf '%s●%s ' $c_ok $c_normal
    end

    # Prompt symbol
    printf '%s❯%s ' $c_symbol $c_normal
end

zoxide init fish | source
