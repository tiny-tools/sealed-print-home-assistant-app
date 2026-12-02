#!/usr/bin/env bash
# Pins the latest relay client release in sealed-print-relay/Dockerfile.
#
# Reads the signed release manifest from the Sealed Print server, verifies its Ed25519 signature with the release
# public key (the same key the relay client checks its updates with) and writes the version and the SHA-256 of the
# Linux binaries into the Dockerfile. Then raise the app version in config.yaml and add a CHANGELOG entry.
#
# Usage: scripts/update-relay.sh [server]   (default https://www.sealedprint.com; needs curl, jq, openssl 3)
set -euo pipefail

SERVER="${1:-https://www.sealedprint.com}"
# RELEASE_PUBLIC_KEY of @sealedprint/shared/relay (Ed25519, SPKI DER, base64)
PUBLIC_KEY="MCowBQYDK2VwAyEAWvlo1cTnKihrRLsesaNfmY2ny8sGQZORvyoohk6kltM="
DOCKERFILE="$(dirname "$0")/../sealed-print-relay/Dockerfile"

work="$(mktemp -d)"
trap 'rm -rf "${work}"' EXIT

curl -fsSL "${SERVER}/downloads/relay/manifest.json" -o "${work}/manifest.json"
jq -j '.payload' "${work}/manifest.json" > "${work}/payload"
jq -r '.signature' "${work}/manifest.json" | base64 -d > "${work}/signature"
{
    echo "-----BEGIN PUBLIC KEY-----"
    echo "${PUBLIC_KEY}"
    echo "-----END PUBLIC KEY-----"
} > "${work}/key.pem"
openssl pkeyutl -verify -pubin -inkey "${work}/key.pem" -rawin -in "${work}/payload" \
    -sigfile "${work}/signature" > /dev/null || {
    echo "Invalid signature of the release manifest" >&2
    exit 1
}

version="$(jq -r '.version' "${work}/payload")"
amd64="$(jq -r '.files["linux-x64"].sha256' "${work}/payload")"
arm64="$(jq -r '.files["linux-arm64"].sha256' "${work}/payload")"
if [[ "$(jq -r '.product' "${work}/payload")" != "sealedprint-relay" || "${amd64}" == "null" || "${arm64}" == "null" ]]; then
    echo "Unexpected release manifest" >&2
    exit 1
fi

sed -i \
    -e "s/^ARG RELAY_VERSION=.*/ARG RELAY_VERSION=${version}/" \
    -e "s/^ARG RELAY_SHA256_AMD64=.*/ARG RELAY_SHA256_AMD64=${amd64}/" \
    -e "s/^ARG RELAY_SHA256_ARM64=.*/ARG RELAY_SHA256_ARM64=${arm64}/" \
    "${DOCKERFILE}"

echo "Relay client ${version} pinned in ${DOCKERFILE}."
echo "Next: scripts/bump-version.sh \"Relay client ${version}.\" (raises the app version, adds a CHANGELOG entry)"
