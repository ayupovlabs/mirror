
#!/usr/bin/env python3

import argparse
import hashlib
import json
import shutil
import sys
from pathlib import Path

REPO = Path.home() / "dev" / "dotfiles"
MANIFEST = REPO / ".dotfiles.json"


def digest(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def load():
    if not MANIFEST.exists():
        return {"version": 1, "files": {}}
    return json.loads(MANIFEST.read_text())


def save(data) -> None:
    MANIFEST.write_text(
        json.dumps(data, indent=2, ensure_ascii=False) + "\n"
    )


def track(path) -> None:
    source = Path(path).expanduser().absolute()

    if not source.is_file():
        sys.exit(f"Not a file: {source}")

    name = source.name
    target = REPO / name
    data = load()

    if name in data["files"]:
        sys.exit(f"Already tracked: {name}")

    if target.exists() or name == MANIFEST.name:
        sys.exit(f"Name collision: {name}")

    shutil.copy2(source, target)

    data["files"][name] = {
        "source": str(source),
        "base": digest(source)
    }

    save(data)
    print(f"Tracked: {source} -> {target}")


def status() -> None:
    data = load()

    for name, info in data["files"].items():
        source = Path(info["source"])
        target = REPO / name
        base = info["base"]

        if not source.is_file():
            print(f"MISSING SOURCE: {source}")
            continue

        if not target.is_file():
            print(f"MISSING REPO FILE: {target}")
            continue

        src_hash = digest(source)
        repo_hash = digest(target)

        if src_hash == repo_hash:
            state = "OK"
        elif src_hash == base:
            state = "REPO CHANGED"
        elif repo_hash == base:
            state = "SOURCE CHANGED"
        else:
            state = "CONFLICT"

        print(f"{state:14} {name}")


def sync() -> None:
    data = load()
    changed = False

    for name, info in data["files"].items():
        source = Path(info["source"])
        target = REPO / name
        base = info["base"]

        if not source.is_file() or not target.is_file():
            print(f"MISSING: {name}")
            continue

        src_hash = digest(source)
        repo_hash = digest(target)

        if src_hash == repo_hash:
            print(f"OK: {name}")
            continue

        if src_hash == base:
            # Изменён файл в репозитории.
            shutil.copy2(target, source)
            print(f"RESTORED: {name}")

        elif repo_hash == base:
            # Изменён исходный файл.
            shutil.copy2(source, target)
            print(f"UPDATED: {name}")

        else:
            # Обе копии изменились независимо.
            print(f"CONFLICT: {name} (manual resolution required)")
            continue

        info["base"] = digest(source)
        changed = True

    if changed:
        save(data)


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Flat dotfiles manager"
    )
    sub = parser.add_subparsers(dest="command", required=True)

    add_parser = sub.add_parser("add")
    add_parser.add_argument("path")

    sub.add_parser("status")
    sub.add_parser("sync")

    args = parser.parse_args()

    if args.command == "add":
        track(args.path)
    elif args.command == "status":
        status()
    elif args.command == "sync":
        sync()


if __name__ == "__main__":
    main()
