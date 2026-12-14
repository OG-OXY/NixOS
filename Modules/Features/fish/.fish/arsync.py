import json
import os
import re
import shutil
import sys


def guid_from_dir(name: str):
    cand = name.rsplit("_", 1)[-1].upper()
    return cand if re.fullmatch(r"[0-9A-F]{16}", cand) else None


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

    active_ids = {
        str(m.get("modId", "")).strip().upper()
        for m in data.get("game", {}).get("mods", [])
        if str(m.get("modId", "")).strip()
    }

    for name in sorted(os.listdir(hdd_archive)):
        src = os.path.join(hdd_archive, name)
        if not os.path.isdir(src):
            continue
        guid = guid_from_dir(name)
        if not guid or guid not in active_ids:
            continue
        dst = os.path.join(nvme_addons, name)
        if not os.path.exists(dst):
            print(f"[{'dry-run ' if dry_run else ''}promote] {name}")
            if not dry_run:
                shutil.move(src, dst)

    for name in sorted(os.listdir(nvme_addons)):
        src = os.path.join(nvme_addons, name)
        if not os.path.isdir(src):
            continue
        guid = guid_from_dir(name)
        if not guid or guid in active_ids:
            continue
        dst = os.path.join(hdd_archive, name)
        if not os.path.exists(dst):
            print(f"[{'dry-run ' if dry_run else ''}archive] {name}")
            if not dry_run:
                shutil.move(src, dst)

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
