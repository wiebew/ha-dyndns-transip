#!/usr/bin/with-contenv bashio

CONFIG_PATH=/data/options.json
echo "Looking for $CONFIG_PATH"

cd /data
if test -f "$CONFIG_PATH"; then
    echo "$CONFIG_PATH was found"

    # Write the TransIP API key from the add-on configuration, readable only by root
    bashio::config 'privatekey' > /data/private.key
    chmod 600 /data/private.key

    {
        echo "domain: \"$(bashio::config 'domain')\""
        echo "accountname: \"$(bashio::config 'accountname')\""
        echo "timetolive: $(bashio::config 'timetolive')"
        echo "privatekeypath: /data/private.key"
        echo "recordtype: \"A\""
        # Legacy single server setting, still supported
        if bashio::config.has_value 'server'; then
            echo "server: \"$(bashio::config 'server')\""
        fi
        echo "servers:"
        for SERVER in $(bashio::config 'servers'); do
            echo "  - \"${SERVER}\""
        done
    } > transip.yaml

    # Show the generated config (without the private key)
    cat /data/transip.yaml

    /cronjob.sh
else
    echo "$CONFIG_PATH not found"
fi
