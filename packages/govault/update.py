#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# dependencies = ["certifi"]
# ///
"""Update update.json from a published GoVault release."""

import argparse
import base64
import json
import re
import ssl
import sys
import tempfile
from pathlib import Path
from typing import TypedDict
from urllib.request import Request, urlopen

import certifi

REPOSITORY = "txchen/govault"
UPDATE_PATH = Path(__file__).resolve().with_name("update.json")
PLATFORM_SUFFIXES = {
    "x86_64-linux": "linux-x64.pkg.tar.gz",
    "aarch64-linux": "linux-arm64.pkg.tar.gz",
    "x86_64-darwin": "macos-x64.dmg",
    "aarch64-darwin": "macos-arm64.dmg",
}


class PlatformSource(TypedDict):
    url: str
    hash: str


class ReleaseHashes(TypedDict):
    version: str
    platforms: dict[str, PlatformSource]


def fetch_bytes(url: str, context: ssl.SSLContext) -> bytes:
    request = Request(url, headers={"User-Agent": "nixos-govault-updater"})
    with urlopen(request, timeout=30, context=context) as response:
        return response.read()


def digest_to_sri(digest: str) -> str:
    if not isinstance(digest, str) or not re.fullmatch(
        r"sha256:[0-9a-fA-F]{64}", digest
    ):
        raise ValueError(f"Invalid SHA-256 digest: {digest!r}")
    checksum = digest.removeprefix("sha256:")
    encoded = base64.b64encode(bytes.fromhex(checksum)).decode("ascii")
    return f"sha256-{encoded}"


def fetch_hashes(version: str | None = None) -> ReleaseHashes:
    context = ssl.create_default_context(cafile=certifi.where())
    api_url = f"https://api.github.com/repos/{REPOSITORY}/releases"
    if version is None:
        release_url = f"{api_url}/latest"
    else:
        tag = f"v{version.removeprefix('v')}"
        if not re.fullmatch(r"v\d+\.\d+\.\d+", tag):
            raise ValueError(f"Unexpected release tag: {tag!r}")
        release_url = f"{api_url}/tags/{tag}"
    release = json.loads(fetch_bytes(release_url, context))

    tag = release["tag_name"]
    if release["draft"] or release["prerelease"]:
        raise ValueError(f"Expected a stable release, got {tag!r}")
    if not re.fullmatch(r"v\d+\.\d+\.\d+", tag):
        raise ValueError(f"Unexpected release tag: {tag!r}")

    version = tag.removeprefix("v")
    assets = {asset["name"]: asset for asset in release["assets"]}
    platforms: dict[str, PlatformSource] = {}
    for system, suffix in PLATFORM_SUFFIXES.items():
        filename = f"govault-{version}-{suffix}"
        asset = assets[filename]
        platforms[system] = {
            "url": asset["browser_download_url"],
            "hash": digest_to_sri(asset["digest"]),
        }
    return {"version": version, "platforms": platforms}


def write_hashes_if_changed(
    path: Path, hashes: ReleaseHashes, *, check: bool = False
) -> bool:
    content = json.dumps(hashes, indent=2, sort_keys=True) + "\n"
    if path.exists() and path.read_text(encoding="utf-8") == content:
        return False
    if not check:
        with tempfile.TemporaryDirectory(
            prefix=".govault-update-", dir=path.parent
        ) as directory:
            temporary_path = Path(directory) / path.name
            temporary_path.write_text(content, encoding="utf-8")
            temporary_path.replace(path)
    return True


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--version",
        help="select a release version or tag instead of the latest stable release",
    )
    parser.add_argument(
        "--check",
        action="store_true",
        help="report pending updates without writing update.json",
    )
    args = parser.parse_args()
    try:
        hashes = fetch_hashes(args.version)
        changed = write_hashes_if_changed(UPDATE_PATH, hashes, check=args.check)
    except (OSError, ValueError, KeyError, TypeError) as error:
        print(f"Failed to update GoVault hashes: {error}", file=sys.stderr)
        return 1

    if changed and args.check:
        print("update.json is out of date, rerun without --check", file=sys.stderr)
        return 1
    if changed:
        print(f"Updated {UPDATE_PATH} to GoVault {hashes['version']}")
    else:
        print(f"GoVault {hashes['version']} is already up to date")
    return 0


if __name__ == "__main__":
    sys.exit(main())
