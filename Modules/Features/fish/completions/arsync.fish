complete -c arsync -f -a '(basename -s .json "/home/ty/.local/share/armaR/configs"/*.json 2>/dev/null)'
complete -c arsync -l dry-run -d 'Preview mod sync without moving files'
complete -c arsync -s h -l help -d 'Show usage'
