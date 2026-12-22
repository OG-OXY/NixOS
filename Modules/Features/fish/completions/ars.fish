complete -c ars -f
complete -c ars -n __fish_is_first_arg -a '(basename -s .json "/home/ty/.local/share/armaR/configs"/*.json 2>/dev/null)' -d 'Server config'
complete -c ars -n 'not __fish_is_first_arg' -l no-block -d 'Do not wait for operation to finish'
complete -c ars -n 'not __fish_is_first_arg' -l runtime -d 'Stop/start until next reboot'
