set -l config_dir "$HOME/.local/share/armaR/configs"
set -l default_addons "$HOME/.local/share/armaR/addons"
set -l default_archive "$HOME/HDD/Games/armaR/archive"

set -l dry_run 0
set -l positional

for arg in $argv
    switch $arg
        case --dry-run
            set dry_run 1
        case -h --help
            echo "usage: arsync [config_name_or_path] [nvme_addons] [hdd_archive] [--dry-run]"
            return 0
        case '*'
            set -a positional $arg
    end
end

set -l cfg_input ""
if set -q positional[1]
    set cfg_input $positional[1]
else
    set cfg_input LRML
end

set -l cfg_path ""
if test -f "$cfg_input"
    set cfg_path "$cfg_input"
else
    set -l cfg_name (string replace -r '\.json$' '' -- "$cfg_input")
    set cfg_path "$config_dir/$cfg_name.json"
end

if not test -f "$cfg_path"
    echo "arsync: config not found: $cfg_path" >&2
    echo "arsync: available configs:" >&2
    set -l cfgs "$config_dir"/*.json
    if test (count $cfgs) -gt 0
        basename -s .json $cfgs >&2
    else
        echo "(none)" >&2
    end
    exit 1
end

set -l nvme_addons "$default_addons"
if set -q positional[2]
    set nvme_addons $positional[2]
end

set -l hdd_archive "$default_archive"
if set -q positional[3]
    set hdd_archive $positional[3]
end

mkdir -p "$nvme_addons" "$hdd_archive"

exec arsync-sync "$cfg_path" "$nvme_addons" "$hdd_archive" "$dry_run"
