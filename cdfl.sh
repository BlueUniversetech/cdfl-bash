# -----------------------------------------------------------------------------
# cdfl: "Change Directory Fuzzy Locator"
# Quickly jump to a directory by (partial) name using fzf.
# - If exact match exists, cd directly.
# - Otherwise, fuzzy search under the given or current directory.
# -----------------------------------------------------------------------------

cdfl() {
    local target="$1"            # The name of the target directory (required)
    local start_dir="${2:-.}"    # Search starting point (default: current dir)

    # --- Show usage if no argument is provided ---
    if [[ -z "$target" ]]; then
        echo -e "\e[33mUsage:\e[0m cdfl <directory> [start-dir]"
        return 1
    fi

    # --- If the exact directory exists, cd directly ---
    if [[ -d "$target" ]]; then
        cd "$target" || return
        ls --color=auto
        return 0
    fi

    # --- Check if fzf is installed ---
    if ! command -v fzf >/dev/null 2>&1; then
        echo -e "\e[31mError:\e[0m 'fzf' is not installed."
        echo -e "\e[33mTip:\e[0m Install it with: sudo apt install fzf"
        echo -e "\e[34mManual search results under '$start_dir':\e[0m"
        find "$start_dir" -type d -iname "*$target*" 2>/dev/null | head -n 20
        return 2
    fi

    # --- Search directories using find + fzf ---
    local found
    found=$(find "$start_dir" -type d -iname "*$target*" 2>/dev/null \
            | fzf --height 20 --reverse --border --prompt="Select directory> ")

    # --- If a directory was selected, cd into it ---
    if [[ -n "$found" ]]; then
        cd "$found" || return
        echo -e "\e[32m→ Changed directory to:\e[0m $found"
        ls --color=auto
        return 0
    else
        echo -e "\e[31mNo matches found for '$target' under '$start_dir'.\e[0m"
        return 1
    fi
}

# -----------------------------------------------------------------------------
# Bash autocompletion
# Enables folder suggestions when pressing [TAB] after typing "cdfl ".
# -----------------------------------------------------------------------------
_cdfl_complete() {
    local cur="${COMP_WORDS[COMP_CWORD]}"
    COMPREPLY=( $(compgen -d -- "$cur") )
}
complete -F _cdfl_complete cdfl
