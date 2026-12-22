function jj_diff --description 'JJ diff working copy\'s parent'
    jj status >/dev/null 2>&1
    jj diff -r @-
    commandline -f repaint
end
