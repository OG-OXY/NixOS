set -l srv_dir "$HOME/HDD/Games/armaR/server"
set -l config_dir "$HOME/.local/share/armaR/configs"
set -l armaR_dir "$HOME/.local/share/armaR"
set -l addons_dir "$armaR_dir/addons"
set -l tmp_dir "$HOME/HDD/Games/armaR/tmp"
set -l hdd_archive "$HOME/HDD/Games/armaR/archive"

set -l skip_update 0
set -l dry_sync 0
set -l cfg_arg ""

for arg in $argv
    switch $arg
        case --no-update
            set skip_update 1
        case --dry-sync
            set dry_sync 1
        case '*'
            if test -z "$cfg_arg"
                set cfg_arg $arg
            end
    end
end

set -l cfg_name (string replace -r '\.json$' '' -- "$cfg_arg")
if test -z "$cfg_name"
    set cfg_name FF_Everon
end

set -l cfg_path "$config_dir/$cfg_name.json"
if not test -f "$cfg_path"
    echo "arserver: config not found: $cfg_path" >&2
    echo "arserver: available configs:" >&2
    set -l cfgs "$config_dir"/*.json
    if test (count $cfgs) -gt 0
        basename -s .json $cfgs >&2
    else
        echo "(none)" >&2
    end
    exit 1
end

mkdir -p "$srv_dir" "$armaR_dir" "$addons_dir" "$tmp_dir" "$hdd_archive"

if test $skip_update -eq 0
    if not command -q steamcmd
        echo "arserver: steamcmd not found in PATH" >&2
        exit 1
    end
    steamcmd \
        +@ShutdownOnFailedCommand 1 \
        +@NoPromptForPassword 1 \
        +force_install_dir "$srv_dir" \
        +login anonymous \
        +app_update 1874900 validate \
        +quit
    or exit $status
end

if command -q arsync
    if test $dry_sync -eq 1
        arsync "$cfg_path" "$addons_dir" "$hdd_archive" --dry-run
    else
        arsync "$cfg_path" "$addons_dir" "$hdd_archive"
    end
else
    echo "arserver: arsync not found in PATH" >&2
    exit 1
end

cd "$srv_dir" || exit 1
exec steam-run ./ArmaReforgerServer \
    -config "$cfg_path" \
    -profile "$armaR_dir" \
    -addonDownloadDir "$armaR_dir" \
    -addonsDir "$addons_dir" \
    -addonTempDir "$tmp_dir" \
    -maxFPS 60 \
    -nothrow
