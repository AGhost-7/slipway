#!/usr/bin/env bash

set -eo pipefail

read -p 'Version: ' version

uv version "$version" --no-sync
git add pyproject.toml uv.lock
git commit -m "Release $version"
git tag -a "$version" -m "Release $version"
git push origin HEAD "$version"
