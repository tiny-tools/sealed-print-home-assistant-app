# Sealed Print apps for Home Assistant

[![Open your Home Assistant instance and show the add app repository dialog with this repository URL pre-filled.][repository-badge]][repository-url]

Home Assistant apps (formerly add-ons) for [Sealed Print](https://www.sealedprint.com), cloud printing and signing
from anywhere.

## Apps

### [Sealed Print Relay](./sealed-print-relay)

![Supports aarch64 Architecture][aarch64-shield]
![Supports amd64 Architecture][amd64-shield]

Turns Home Assistant into a print server: connects the printers in your network to Sealed Print as destinations.
Computers, phones, email and Home Assistant automations print to them from anywhere, a replacement for the
discontinued Google Cloud Print. Outbound connections only: no open ports, no port forwarding, no VPN.

- Network printers over IPP (IPP Everywhere) or the queues of a CUPS server, no printer drivers.
- Runs on Home Assistant OS and supervised installations on amd64 and aarch64 (Raspberry Pi 4 and 5, Home Assistant
  Green and Yellow).
- Print from automations: camera snapshots, PDF files and notification texts
  ([guide](https://www.sealedprint.com/docs/print-from-home-assistant)).

## Installation

1. Select the button above, or in Home Assistant go to **Settings → Apps → Install app**, open the menu at the top
   right, select **Repositories** and add `https://github.com/tiny-tools/sealed-print-home-assistant-app`.
2. Install **Sealed Print Relay** and follow its Documentation tab.

## How it is built

This repository is a read-only mirror: the app is developed in the Sealed Print repository (directory
`integrations/home-assistant-app`), which pushes every change here. Please report problems as issues; pull requests
cannot be merged here.

It only holds the packaging. The image downloads the signed relay client release for Linux from the Sealed Print
server, pinned by SHA-256 in [the Dockerfile](./sealed-print-relay/Dockerfile).
[`scripts/update-relay.sh`](./scripts/update-relay.sh) verifies the release manifest's signature and pins a new
release, [`scripts/bump-version.sh`](./scripts/bump-version.sh) raises the app version; every relay release does both
automatically. GitHub Actions builds the images for amd64 and aarch64 and publishes them as
`ghcr.io/tiny-tools/sealed-print-relay`.

Build the image locally:

```bash
docker build -t sealed-print-relay sealed-print-relay
```

## Maintainer

Tiny Tools Microservices GmbH, [team@tinytools.io](mailto:team@tinytools.io)

## License

The packaging in this repository is licensed under MIT, see [LICENSE](LICENSE). The relay client that the image
downloads is Sealed Print software and is used under the
[Sealed Print terms of service](https://www.sealedprint.com/terms).

[repository-badge]: https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg
[repository-url]: https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Ftiny-tools%2Fsealed-print-home-assistant-app
[aarch64-shield]: https://img.shields.io/badge/aarch64-yes-green.svg
[amd64-shield]: https://img.shields.io/badge/amd64-yes-green.svg
