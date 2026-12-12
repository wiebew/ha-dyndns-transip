# Home Assistant add-on repository: DynDNS for TransIP

This repository contains one add-on, in the [`dyndns_transip`](dyndns_transip) folder.

Keeps the DNS records of your TransIP domain pointing at your home's public IP address.

Internet providers can change your external IP address without notice. This add-on looks up your current public IP (via [ipify.org](https://www.ipify.org)) once a day and when the add-on starts. It then updates the A records of one or more host names in your TransIP domain, for example `home.example.org` and `vpn.example.org`. Records that don't exist yet are created. All other DNS records of the domain are left untouched.

It uses [dyndns-transip](https://github.com/wiebew/dyndns-transip) under the hood.

## Installation

1. In Home Assistant, go to **Settings** → **Add-ons** → **Add-on Store**, open the ⋮ menu → **Repositories**.
2. Add `https://github.com/wiebew/ha-dyndns-transip`.
3. Find **DynDNS for TransIP**, click it and click **Install**.

## Before you start

1. You need a domain registered at TransIP.
2. Turn on the API in the [TransIP control panel](https://www.transip.nl/cp/account/api/) and create a key pair. Copy the private key that is shown; TransIP shows it only once.
3. If you use the IP whitelist for the API key, add your home IP, or turn the whitelist off for this key. Otherwise the add-on can't log in after your IP changes.

## Configuration

Example:

```yaml
domain: "example.org"
servers:
  - "home"
  - "vpn"
accountname: "your-transip-username"
timetolive: 300
privatekey: |
  -----BEGIN PRIVATE KEY-----
  MIIEvQIBADANBgkqhkiG9w0BAQEFAASC...
  ...
  -----END PRIVATE KEY-----
```

| Option | Required | Description |
|---|---|---|
| `domain` | yes | Your domain at TransIP, without a host name in front, e.g. `example.org`. |
| `servers` | yes | List of host names within the domain that should point to your public IP. `home` becomes `home.example.org`. Use one entry per line. The bare domain (`example.org` itself) is not supported. |
| `accountname` | yes | Your TransIP account (login) name. |
| `timetolive` | yes | TTL of the DNS records in seconds: how long other DNS servers may cache the address. A low value such as `300` (5 minutes) means a changed IP is picked up quickly. |
| `privatekey` | yes | The complete private key of your TransIP API key pair, including the `-----BEGIN PRIVATE KEY-----` and `-----END PRIVATE KEY-----` lines. Use `\|` and indent the lines, as in the example. |
| `server` | no | Old single-host setting from version 1.0. It still works and is combined with `servers`, but use `servers` for new setups. |

The add-on creates and updates IPv4 (`A`) records only.

## Running

After saving the configuration, click **Start**. The log shows what was checked and changed, for example:

```text
Check on Account: your-transip-username, Domain: example.org, Servers: [home vpn], RecordType: A
My IP Address: 12.34.56.78
home.example.org: correct with IP 12.34.56.78, nothing to change
vpn.example.org: not found, adding A record 12.34.56.78 (TTL 300)
DNS for example.org updated
```

The check then runs again every night at 02:00. To check right away (after changing the configuration, for example), restart the add-on.

## Security

The private key is stored only in the add-on's private data folder (`/data`) and is never written to the log. Anyone with this key can change all DNS records of your TransIP account, so keep it out of screenshots and backups you share.
