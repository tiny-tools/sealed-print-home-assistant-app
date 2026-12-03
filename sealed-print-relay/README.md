# Home Assistant App: Sealed Print Relay

Turns Home Assistant into a print server: print from anywhere to the printers in your home or office network.

![Supports aarch64 Architecture][aarch64-shield]
![Supports amd64 Architecture][amd64-shield]

[Sealed Print](https://www.sealedprint.com) is cloud printing: computers, phones, email and other services
print to personal printer URLs, and Sealed Print delivers the jobs to your printers. This app is the relay client
for Home Assistant. It connects the network printers you list in its configuration to your Sealed Print
organization as destinations. It only connects outbound, so you open no ports and need no VPN.

- Print from computers, phones, email and Home Assistant automations, at home or on the road.
- Network printers over IPP (IPP Everywhere) or the queues of a CUPS server, no printer drivers.
- Outbound connections only: no port forwarding, no VPN, no public Home Assistant URL needed.
- Status page in the Home Assistant sidebar.

See the Documentation tab for setup.

[aarch64-shield]: https://img.shields.io/badge/aarch64-yes-green.svg
[amd64-shield]: https://img.shields.io/badge/amd64-yes-green.svg
