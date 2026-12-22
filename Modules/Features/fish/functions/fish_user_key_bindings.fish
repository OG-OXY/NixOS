function fish_user_key_bindings --description 'Append user defined binds to default fish keybinds'
    bind -M normal \cs jol
    bind -M insert \cs jol
    bind \cs jol

    bind -M normal \cr jor
    bind -M insert \cr jor
    bind \cr jor

    bind -M normal \cj jj_diff
    bind -M insert \cj jj_diff
    bind \cj jj_diff

    bind -M normal \cy cpcmdln
    bind -M insert \cy cpcmdln
    bind \cy cpcmdln
end
