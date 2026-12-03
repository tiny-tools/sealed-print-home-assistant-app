# Sealed Print Relay

This app connects the printers in your network to [Sealed Print](https://www.sealedprint.com). Everything you send
to Sealed Print (from a computer, a phone, by email or through the API) can then be printed on them, from wherever
you are. The app only connects outbound: no open ports, no port forwarding, no VPN.

## Before you start

- Network printers that speak IPP, with their addresses, for example `ipp://192.168.1.20/ipp/print`. Most network
  printers sold in the last ten years do. The address is usually shown in the printer's web interface or network
  settings. Alternatively, a CUPS server that already has your printers set up.
- A Sealed Print account. Any member of an organization can connect a relay client, on every plan.

## Setup

1. Install the app and open its **Configuration** tab.
2. Add your printers under **Printers**: a name (how the printer appears in Sealed Print) and its IPP address.

   ```yaml
   - name: Office
     url: ipp://192.168.1.20/ipp/print
   - name: Labels
     url: ipps://192.168.1.21/ipp/print
   ```

3. Start the app and select **Open Web UI** (or **Sealed Print** in the sidebar). The page shows a code.
4. Select **Open the confirmation page**, sign in to Sealed Print, check that the code matches and select
   **Connect**.
5. In Sealed Print, go to **Computers** and switch on **Shared** for the printers that should become destinations.
   Share them with all members in the **Access** column if others should print to them too.

From then on, jobs for these destinations print here. The app keeps the connection across restarts and updates.

## Options

| Option | Description |
| --- | --- |
| `printers` | Network printers as `name` and `url` (`ipp://` or `ipps://`). |
| `cups_url` | Optional: a CUPS server instead of the list, for example `ipp://192.168.1.10:631`. All its queues are offered; `printers` is then ignored. |
| `name` | Optional: how this Home Assistant appears under **Computers** in Sealed Print. Default: `Home Assistant`. |
| `server` | Optional: another Sealed Print server. Default: `https://www.sealedprint.com`. |

After changing the options, restart the app. Printers you add appear under **Computers** in Sealed Print, where you
share them.

## Printing from Home Assistant automations

Automations can print too: camera snapshots and PDF files through an API endpoint (`shell_command` with `curl`), and
notification texts through an inbound email address. See
[Print from Home Assistant](https://www.sealedprint.com/docs/print-from-home-assistant).

## Status page

**Open Web UI** shows the status page of the relay client: the connected organizations, the shared printers, the
code while connecting, and buttons to connect a further organization or to read the printer capabilities again.
Only Home Assistant administrators see it.

## Troubleshooting

- **No code shown:** the app may already be connected. Check **Computers** in Sealed Print. The code is also written
  to the app's **Log** tab.
- **A printer is missing or jobs do not arrive at it:** Home Assistant cannot reach the printer address. Check the
  address, prefer the printer's IP address over a `.local` name, and restart the app.
- **Jobs fail at the printer:** open the job in Sealed Print; the delivery shows the printer's own message. Check that
  the printer accepts PDF over IPP (IPP Everywhere).
- **Remove the app:** uninstall it in Home Assistant, then remove the computer under **Computers** in Sealed Print.

## Privacy

Documents travel encrypted (HTTPS) from Sealed Print to this app and from there to your printer over your local
network. The app stores only the connection (a secret token per organization) in its own storage, which is part of
your Home Assistant backups.

## Support

Questions and problems: [support](https://www.sealedprint.com/docs/support) or an issue in the
[GitHub repository](https://github.com/tiny-tools/sealed-print-home-assistant-app/issues).
