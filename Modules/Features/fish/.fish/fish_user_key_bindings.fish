if not functions -q __copy_commandline
    function __copy_commandline
        #echo "--- BINDING FIRED ---" >> /tmp/fish_debug.log
        set -l cmd (commandline)
        #echo "CMD: '$cmd'" >> /tmp/fish_debug.log
        echo -n "$cmd" | rusty-clip # 2>> /tmp/fish_debug.log
    end
end
bind -M normal \cy __copy_commandline
bind -M insert \cy __copy_commandline
bind \cy __copy_commandline

# --- 2. Snapshot + jol Full Inline Execution (Ctrl+X) ---
if not functions -q __exec_jol
    function __exec_jol
        # Force snapshot via status
        jj status >/dev/null 2>&1
        jj op log --no-graph --template 'if(!description.starts_with("args: jj log"), id.short() ++ "\t" ++ user ++ "\t" ++ time.start().ago() ++ "\t" ++ description ++ "\n")' -n 100 | fzf --ansi --delimiter="\t" --with-nth=2.. --preview 'set -l op (printf "%s" {1} | string replace -ra "\x1b\\[[0-9;]*m" ""); jj diff --git --at-op $op' --preview-window=right:50%
        commandline -f repaint
    end
end
bind -M normal \cs __exec_jol
bind -M insert \cs __exec_jol
bind \cs __exec_jol

if not functions -q __exec_jor_restore
    function __exec_jor_restore
        jj status >/dev/null 2>&1
        jj op log --no-graph --template 'if(!description.starts_with("args: jj log"), id.short() ++ "\t" ++ user ++ "\t" ++ time.start().ago() ++ "\t" ++ description ++ "\n")' -n 100 | fzf --ansi --delimiter="\t" --with-nth=2.. --preview 'set -l op (printf "%s" {1} | string replace -ra "\x1b\\[[0-9;]*m" ""); jj diff --git --at-op $op' --preview-window=right:50% --bind 'enter:execute(set -l op (printf "%s" {1} | string replace -ra "\x1b\\[[0-9;]*m" ""); read -p "echo -e \"\nRestore operation $op? [y/N] \"" -l confirm; if test "$confirm" = "y" -o "$confirm" = "Y"; echo -e "\n[Restoring operation $op...]"; jj op restore $op; else; echo -e "\n[Aborted restoration for $op]"; end)+accept'
        commandline -f repaint
    end
end
bind -M normal \cr __exec_jor_restore
bind -M insert \cr __exec_jor_restore
bind \cr __exec_jor_restore

# --- 3. Parent Diff Full Inline Execution (Ctrl+j) ---
if not functions -q __exec_jj_diff
    function __exec_jj_diff
        jj status >/dev/null 2>&1
        jj diff -r @-
        commandline -f repaint
    end
end
bind -M normal \cj __exec_jj_diff
bind -M insert \cj __exec_jj_diff
bind \cj __exec_jj_diff
