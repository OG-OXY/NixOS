complete -c arserver -f -a '(basename -s .json "/home/ty/.local/share/armaR/configs"/*.json 2>/dev/null)'
complete -c arserver -l no-update -d 'Skip steamcmd app_update'
complete -c arserver -l dry-sync -d 'Preview mod sync without moving files'
