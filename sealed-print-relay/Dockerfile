# https://developers.home-assistant.io/docs/apps/configuration#app-dockerfile
# Debian base: the relay client is a single executable built against glibc.
ARG BUILD_FROM=ghcr.io/home-assistant/base-debian:trixie
FROM ${BUILD_FROM}

# Relay client release, pinned by SHA-256 (scripts/update-relay.sh takes them from the signed release manifest).
# It comes from the downloads of the Sealed Print server, like every relay client update.
ARG RELAY_VERSION=1.0.0-rc.73
ARG RELAY_SHA256_AMD64=687279afbae33ebd7e1474fa70272b28abcde9c6dfabbc106effb4f14e52fe49
ARG RELAY_SHA256_ARM64=7451cb054ef8de7569667fd6ec517276e173f008f9f1f82786b17b981c04bf17
ARG RELAY_DOWNLOAD_URL=https://www.sealedprint.com/downloads/relay

ARG TARGETARCH
RUN \
    if [ -z "${TARGETARCH}" ]; then \
        echo "TARGETARCH is not set, please use Docker BuildKit for the build." && exit 1; \
    fi \
    && case "${TARGETARCH}" in \
        amd64) target="linux-x64" sha256="${RELAY_SHA256_AMD64}" ;; \
        arm64) target="linux-arm64" sha256="${RELAY_SHA256_ARM64}" ;; \
        *) echo "Unsupported TARGETARCH: ${TARGETARCH}" && exit 1 ;; \
    esac \
    && curl -fsSL -o /usr/bin/sealedprint-relay \
        "${RELAY_DOWNLOAD_URL}/${RELAY_VERSION}/sealedprint-relay-${RELAY_VERSION}-${target}" \
    && echo "${sha256}  /usr/bin/sealedprint-relay" | sha256sum -c - \
    && chmod 755 /usr/bin/sealedprint-relay

COPY rootfs /

# The Supervisor restarts the app when the relay client stops answering (status page on loopback, allowed with Ingress)
HEALTHCHECK --interval=60s --timeout=10s --start-period=60s --retries=3 \
    CMD curl -fsS -o /dev/null http://127.0.0.1:47315/status.json || exit 1

LABEL \
    org.opencontainers.image.title="Home Assistant App: Sealed Print Relay" \
    org.opencontainers.image.description="Connects the printers in your network to Sealed Print." \
    org.opencontainers.image.source="https://github.com/tiny-tools/sealed-print-home-assistant-app" \
    org.opencontainers.image.url="https://www.sealedprint.com"
