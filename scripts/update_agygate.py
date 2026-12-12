"""Sync AgyGate with the latest stable GitHub release."""
import hashlib
import re
import subprocess
from pathlib import Path

REPO = "andreeyka/agygate"


def download(tag, asset):
    return subprocess.check_output([
        "gh", "release", "download", tag, "-R", REPO, "-p", asset, "-O", "-"
    ])


def verified_hash(tag, platform, sums):
    name = f"agygate-{tag}-{platform}"
    data = download(tag, name)
    digest = hashlib.sha256(data).hexdigest()
    if [digest, name] not in sums:
        raise ValueError(f"Checksum mismatch for {name}")
    return digest


def version_tuple(version):
    if not re.fullmatch(r"[0-9]+\.[0-9]+\.[0-9]+", version):
        raise ValueError(f"Expected a stable version, got {version!r}")
    return tuple(map(int, version.split(".")))


def update():
    tag = subprocess.check_output(
        ["gh", "api", f"repos/{REPO}/releases/latest", "--jq", ".tag_name"], text=True
    ).strip()
    version = tag.removeprefix("v")
    path = Path("Formula/agygate.rb")
    formula = path.read_text()
    current = re.search(r'^  version "([^"]+)"$', formula, re.M)[1]
    if version_tuple(version) <= version_tuple(current):
        return

    sums = [line.split() for line in download(tag, "SHA256SUMS").decode().splitlines()]
    formula = formula.replace(f'version "{current}"', f'version "{version}"')
    for os in ("darwin", "linux"):
        for arch in ("amd64", "arm64"):
            platform = f"{os}-{arch}.tar.gz"
            digest = verified_hash(tag, platform, sums)
            pattern = rf'(-{re.escape(platform)}"\n +sha256 ")[a-f0-9]{{64}}"'
            formula, count = re.subn(pattern, rf'\g<1>{digest}"', formula)
            if count != 1:
                raise ValueError(f"Expected one URL and checksum for {platform}")
    path.write_text(formula)


if __name__ == "__main__":
    update()
