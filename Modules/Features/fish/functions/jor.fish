function jor --description 'JJ OP Log: Restore to a previous operation with diff preview'
    jj status >/dev/null 2>&1
    # Testing without --git: put back after the jj diff following the string replace -ra to return to git style diffs.
    jj op log --no-graph --template 'if(!description.starts_with("args: jj log"), id.short() ++ "\t" ++ user ++ "\t" ++ time.start().ago() ++ "\t" ++ description ++ "\n")' -n 100 | fzf --ansi --delimiter="\t" --with-nth=2.. --preview 'set -l op (printf "%s" {1} | string replace -ra "\x1b\\[[0-9;]*m" ""); jj diff --at-op $op' --preview-window=right:50% --bind 'enter:execute(set -l op (printf "%s" {1} | string replace -ra "\x1b\\[[0-9;]*m" ""); read -p "echo -e \"\nRestore operation $op? [y/N] \"" -l confirm; if test "$confirm" = "y" -o "$confirm" = "Y"; echo -e "\n[Restoring operation $op...]"; jj op restore $op; else; echo -e "\n[Aborted restoration for $op]"; end)+accept'
    commandline -f repaint
end
