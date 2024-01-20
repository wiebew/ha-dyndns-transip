#!/usr/bin/with-contenv bashio

CONFIG_PATH=/data/options.json
echo "Looking for $CONFIG_PATH"

cd /data
if test -f "$CONFIG_PATH"; then
    echo "$CONFIG_PATH was found"
    PRIVATEKEY="$(bashio::config 'privatekey')"
    DOMAIN="$(bashio::config 'domain')"
    SERVER="$(bashio::config 'server')"
    ACCOUNTNAME="$(bashio::config 'accountname')"
    TIMETOLIVE="$(bashio::config 'timetolive')"

    echo "domain: $DOMAIN" > transip.yaml
    echo "server: $SERVER" >> transip.yaml
    echo "accountname: $ACCOUNTNAME" >> transip.yaml
    echo "timetolive: $TIMETOLIVE" >> transip.yaml
    echo "privatekeypath: /private.key" >> transip.yaml
    echo "recordtype: \"A\"" >> transip.yaml
    echo "" >> transip.yaml

    cat "/data/transip.yaml"

    /cronjob.sh
else
    echo "$CONFIG_PATH not found"
fi
