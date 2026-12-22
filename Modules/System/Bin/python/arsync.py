import json
import os
import re
import shutil
import sys

GUID_RE = re.compile(r"^[0-9A-F]{16}$")
DEPS_BLOCK_RE = re.compile(r"\bDependencies\s*\{(.*?)\}", re.DOTALL)
QUOTED_ID_RE = re.compile(r'"([0-9A-Fa-f]{16})"')


def guid_from_dir(name: str):
    cand = name.rsplit("_", 1)[-1].upper()
    return cand if GUID_RE.fullmatch(cand) else None


def index_addon_dirs(*dirs: str) -> dict[str, str]:
    guid_to_dir: dict[str, str] = {}
    for base in dirs:
        if not base or not os.path.isdir(base):
            continue
        for entry in sorted(os.listdir(base)):
            full_path = os.path.join(base, entry)
            if not os.path.isdir(full_path):
                continue
            guid = guid_from_dir(entry)
            if guid and guid not in guid_to_dir:
                guid_to_dir[guid] = full_path
    return guid_to_dir


def parse_gproj_dependencies(addon_dir: str) -> set[str]:
    deps: set[str] = set()
    for root, _, files in os.walk(addon_dir):
        for fname in files:
            if not fname.endswith(".gproj"):
                continue
            gproj_path = os.path.join(root, fname)
            try:
                with open(gproj_path, "r", encoding="utf-8", errors="ignore") as f:
                    content = f.read()
            except OSError:
                continue
            for block in DEPS_BLOCK_RE.findall(content):
                for match in QUOTED_ID_RE.findall(block):
                    deps.add(match.upper())
    return deps


def resolve_transitive_ids(
    seed_ids: set[str], guid_to_dir: dict[str, str]
) -> set[str]:
    resolved = set(seed_ids)
    queue = list(seed_ids)

    while queue:
        current = queue.pop(0)
        addon_dir = guid_to_dir.get(current)
        if not addon_dir:
            continue
        for dep_id in parse_gproj_dependencies(addon_dir):
            if dep_id not in resolved:
                resolved.add(dep_id)
                queue.append(dep_id)

    return resolved


def sync_dir(src_dir: str, dst_dir: str, keep_pred, action: str, dry_run: bool):
    prefix = "[dry-run " if dry_run else "["
    for name in sorted(os.listdir(src_dir)):
        src = os.path.join(src_dir, name)
        if not os.path.isdir(src):
            continue
        guid = guid_from_dir(name)
        if not guid or not keep_pred(guid):
            continue
        dst = os.path.join(dst_dir, name)
        if os.path.exists(dst):
            print(f"{prefix}{action}-dedup] {name}")
            if not dry_run:
                shutil.rmtree(src)
        else:
            print(f"{prefix}{action}] {name}")
            if not dry_run:
                shutil.move(src, dst)


def main() -> int:
    if len(sys.argv) < 5:
        print(
            "usage: arsync-sync <config.json> <nvme_addons> <hdd_archive> <0|1>",
            file=sys.stderr,
        )
        return 1

    cfg_path, nvme_addons, hdd_archive, dry_flag = sys.argv[1:5]
    dry_run = dry_flag == "1"

    with open(cfg_path, "r", encoding="utf-8") as f:
        data = json.load(f)

    config_ids = {
        str(m.get("modId", "")).strip().upper()
        for m in data.get("game", {}).get("mods", [])
        if str(m.get("modId", "")).strip()
    }

    guid_to_dir = index_addon_dirs(nvme_addons, hdd_archive)
    active_ids = resolve_transitive_ids(config_ids, guid_to_dir)

    sync_dir(hdd_archive, nvme_addons, lambda g: g in active_ids, "promote", dry_run)
    sync_dir(nvme_addons, hdd_archive, lambda g: g not in active_ids, "archive", dry_run)

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
