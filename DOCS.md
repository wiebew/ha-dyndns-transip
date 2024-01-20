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
1. Have decided on a servername in that domain (e.g. server1, this will form the FQDN server1.bla.nl).
1. Create an api private key in your Transip account settings.
1. You do need to create a DNS recors for your server, this add on will create it for you in the DNS records of your domain.

### Domain

At this moment just a domain "bla.nl" is not supported, you need a severname as well to make a name like `huisje.bla.nl` or `mystuff.somedomain.dev`
The domain can be whatever you want.

### Configuration

You always need to provide the following entries within the configuration:

Generate an API key from the TransIP Control Panel at https://www.transip.nl/cp/account/api/.

```yaml
domain: "bla.nl"
server: "yourservername"
accountname: "name of transip account"
timetolive: 300 # TTL value for DNS that cache your adress in seconds, change as you see fit
privatekey: |
  -----BEGIN PRIVATE KEY-----
  MII..ABCDEFGHIJKLMNOPQRSTUVWXYZ
  AAAAAABCDEFGHIJKLMNOPQRSTUVWXYZ
  -----END PRIVATE KEY-----
```

### Running

Once config has been done, press **start** to run the add-on, it should show a log similar to this:

```text
domain: xxxx.xx
server: yyy
accountname: zzzzz
timetolive: 300
2023/02/08 08:50:27 *** Starting dyndns-transip check on Account: zzzz, Domain: xxxx.xx , Server: yyy
2023/02/08 08:50:28 My IP Address: 12.34.56.78
2023/02/08 08:50:30 Found server yyy in DNS record
```
