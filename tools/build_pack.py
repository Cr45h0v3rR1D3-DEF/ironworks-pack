"""Builds the packwiz pack for Ironworks.

Usage: python tools/build_pack.py <path to ironworks jar> <pack version>

Writes pack.toml, index.toml, mods/fabric-api.pw.toml and copies the
Ironworks jar into mods/. Friends' launchers read pack.toml through
packwiz-installer and download whatever changed.
"""
import hashlib
import pathlib
import shutil
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
MINECRAFT = "1.21.1"
FABRIC = "0.20.1"

# Fabric API comes straight from Modrinth's CDN (looked up by hash on 2026-12-24).
FABRIC_API = {
    "name": "Fabric API",
    "filename": "fabric-api-0.116.17+1.21.1.jar",
    "url": "https://cdn.modrinth.com/data/P7dR8mSH/versions/Mys3P7lK/fabric-api-0.116.17%2B1.21.1.jar",
    "sha1": None,  # filled from the local copy below
    "project": "P7dR8mSH",
    "version": "Mys3P7lK",
}
LOCAL_FABRIC_API = pathlib.Path(
    r"C:\Users\dadef\Downloads\PrismLauncher-Windows-MinGW-w64-Portable-11.0.2"
    r"\instances\Ironworks and Unslept 1.21.1\minecraft\mods\fabric-api-0.116.17+1.21.1.jar"
)


def sha(path, algo):
    h = hashlib.new(algo)
    h.update(pathlib.Path(path).read_bytes())
    return h.hexdigest()


def write(rel, text):
    p = ROOT / rel
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(text, encoding="utf-8", newline="\n")
    return p


def main():
    jar = pathlib.Path(sys.argv[1])
    version = sys.argv[2]
    mods = ROOT / "mods"
    mods.mkdir(exist_ok=True)
    for old in mods.glob("ironworks*.jar"):
        old.unlink()
    shutil.copyfile(jar, mods / "ironworks.jar")

    FABRIC_API["sha1"] = sha(LOCAL_FABRIC_API, "sha1")
    write("mods/fabric-api.pw.toml", f'''name = "{FABRIC_API['name']}"
filename = "{FABRIC_API['filename']}"
side = "both"

[download]
url = "{FABRIC_API['url']}"
hash-format = "sha1"
hash = "{FABRIC_API['sha1']}"

[update.modrinth]
mod-id = "{FABRIC_API['project']}"
version = "{FABRIC_API['version']}"
''')

    entries = [
        ("mods/fabric-api.pw.toml", True),
        ("mods/ironworks.jar", False),
    ]
    lines = ['hash-format = "sha256"', ""]
    for rel, meta in entries:
        lines.append("[[files]]")
        lines.append(f'file = "{rel}"')
        lines.append(f'hash = "{sha(ROOT / rel, "sha256")}"')
        if meta:
            lines.append("metafile = true")
        lines.append("")
    write("index.toml", "\n".join(lines))

    write("pack.toml", f'''name = "Ironworks"
author = "Dade"
version = "{version}"
pack-format = "packwiz:1.1.0"

[index]
file = "index.toml"
hash-format = "sha256"
hash = "{sha(ROOT / 'index.toml', 'sha256')}"

[versions]
minecraft = "{MINECRAFT}"
fabric = "{FABRIC}"
''')
    print(f"pack {version}: ironworks.jar {sha(mods / 'ironworks.jar', 'sha256')[:12]}")


if __name__ == "__main__":
    main()
