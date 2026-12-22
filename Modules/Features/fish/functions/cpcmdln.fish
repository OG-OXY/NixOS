function cpcmdln --description 'Copy commandline to system clipboard'
    set -l cmd (commandline)
    echo -n "$cmd" | rusty-clip
end
