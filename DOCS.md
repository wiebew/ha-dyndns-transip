# Home Assistant Add-on: Dyndns for Transip

This plug will check if your current public ip adres and DNS records are still matching once every 24h. If the records do not match a new entry will be created and the ip adress will at Transip will be updated to the current value.

## Installation

Follow these steps to get the add-on installed on your system:

1. Navigate in your Home Assistant frontend to **Settings** -> **Add-ons** -> **Add-ons Store** -> (triple vertical dots) -> **Repositories**
1. Add `https://github.com/wiebew/ha-dyndns-transip` to the list
1. Find the "Dyndns for Transip" add-on and click it.
1. Click on the "INSTALL" button.

## How to use

To use this add-on, you need to

1. Have a domain registered at Transip (bla.nl).
1. Have decided on one or more server names in that domain (e.g. home and vpn, which form the FQDNs home.bla.nl and vpn.bla.nl).
1. Create an api private key in your Transip account settings.
1. You don't need to create the DNS records yourself; this add-on creates them in the DNS records of your domain.

### Domain

At this moment just a domain "bla.nl" is not supported, you need a severname as well to make a name like `huisje.bla.nl` or `mystuff.somedomain.dev`
The domain can be whatever you want.

### Configuration

You always need to provide the following entries within the configuration:

Generate an API key from the TransIP Control Panel at https://www.transip.nl/cp/account/api/.

```yaml
domain: "bla.nl"
servers:
  - "home"
  - "vpn"
accountname: "name of transip account"
timetolive: 300 # TTL value for DNS that cache your adress in seconds, change as you see fit
privatekey: |
  -----BEGIN PRIVATE KEY-----
  MII..ABCDEFGHIJKLMNOPQRSTUVWXYZ
  AAAAAABCDEFGHIJKLMNOPQRSTUVWXYZ
  -----END PRIVATE KEY-----
```

`servers` is a list: add one host name per line. The old `server` setting (a single name) from version 1.0 still works and is combined with `servers`.

### Running

Once config has been done, press **start** to run the add-on, it should show a log similar to this:

```text
Check on Account: zzzz, Domain: xxxx.xx, Servers: [home vpn], RecordType: A
My IP Address: 12.34.56.78
home.xxxx.xx: correct with IP 12.34.56.78, nothing to change
vpn.xxxx.xx: not found, adding A record 12.34.56.78 (TTL 300)
DNS for xxxx.xx updated
```
