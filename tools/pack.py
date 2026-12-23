#!/usr/bin/env python3
"""Pack each mod as a .zip and write the list that the launcher's Find mods tab reads.

Run after changing a mod's version:  python3 tools/pack.py
"""
import json, pathlib, zipfile

root = pathlib.Path(__file__).resolve().parent.parent
site = "https://ppoggi.github.io/kanto-mods/"
downloads = root / "docs" / "download"
downloads.mkdir(parents=True, exist_ok=True)

mods = []
for folder in sorted((root / "mods").iterdir()):
    info = json.loads((folder / "manifest.json").read_text())
    # The name never changes: the launcher keeps its list for a day, and an old list
    # must still lead to a file. Files with a version in the name are for lists saved
    # before this, so leave them in place.
    name = f"{info['id']}.zip"
    with zipfile.ZipFile(downloads / name, "w", zipfile.ZIP_DEFLATED) as pack:
        for file in sorted(folder.rglob("*")):
            if file.is_file():
                # a fixed date, so an unchanged mod gives an unchanged zip
                entry = zipfile.ZipInfo(str(file.relative_to(folder.parent)), (2026, 1, 1, 0, 0, 0))
                entry.compress_type = zipfile.ZIP_DEFLATED
                entry.external_attr = 0o644 << 16
                pack.writestr(entry, file.read_bytes())
    mods.append({
        "id": info["id"], "folder": folder.name, "title": info["name"], "author": "ppoggi",
        "version": info["version"], "summary": info["description"], "categories": [info["category"]],
        "tags": [], "games": info["games"], "repo": "https://github.com/ppoggi/kanto-mods",
        "downloadURL": site + "download/" + name, "update_check": "off", "api": info["api"],
        "game_version": info["game_version"], "profile": info["profile"],
        "permissions": info["permissions"], "dependencies": info["dependencies"],
        "conflicts": info["conflicts"],
    })
index = {"schema_version": 1, "categories": ["GAMEPLAY"], "mods": mods}
(root / "docs" / "data" / "index.json").write_text(json.dumps(index, indent=2) + "\n")
print("\n".join(f"{m['title']} {m['version']}" for m in mods))
