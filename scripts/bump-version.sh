#!/usr/bin/env bash
# Raises the patch version of the app in config.yaml and adds a CHANGELOG entry.
#
# Usage: scripts/bump-version.sh "<changelog line>"   (prints the new version; in GitHub Actions also as output)
set -euo pipefail

APP="$(dirname "$0")/../sealed-print-relay"
note="${1:?Usage: scripts/bump-version.sh \"<changelog line>\"}"

current="$(sed -n 's/^version: "\(.*\)"$/\1/p' "${APP}/config.yaml")"
if [[ ! "${current}" =~ ^([0-9]+)\.([0-9]+)\.([0-9]+)$ ]]; then
    echo "Unexpected version '${current}' in config.yaml" >&2
    exit 1
fi
next="${BASH_REMATCH[1]}.${BASH_REMATCH[2]}.$((BASH_REMATCH[3] + 1))"

sed -i "s/^version: \".*\"$/version: \"${next}\"/" "${APP}/config.yaml"
# New entry right below the "# Changelog" heading
sed -i "0,/^# Changelog$/s//# Changelog\n\n## ${next}\n\n- ${note}/" "${APP}/CHANGELOG.md"

echo "${next}"
if [[ -n "${GITHUB_OUTPUT:-}" ]]; then
    echo "version=${next}" >> "${GITHUB_OUTPUT}"
fi
