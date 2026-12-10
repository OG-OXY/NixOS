set -l srv_dir "$HOME/.local/share/Steam/steamapps/common/Arma Reforger Server"
set -l config_dir "$HOME/.local/share/Steam/steamapps/compatdata/1874880/pfx/drive_c/users/steamuser/Documents/My Games/ArmaReforger/serverConfigs"
set -l profile_dir "$HOME/.local/share/Steam/steamapps/compatdata/1874880/pfx/drive_c/users/steamuser/Documents/My Games/ArmaReforger"

set -l cfg_name (string replace -r '\.json$' '' -- "$argv[1]")
if test -z "$cfg_name"
    set cfg_name LRML
end

set -l cfg_path "$config_dir/$cfg_name.json"
if not test -f "$cfg_path"
    echo "Config not found: $cfg_path" >&2
    echo "Available configs:" >&2
    ls -1 "$config_dir"/*.json | xargs -n 1 basename -s .json >&2
    exit 1
end

cd "$srv_dir" || exit 1
exec steam-run ./ArmaReforgerServer -config "$cfg_path" -profile "$profile_dir" -nothrow
