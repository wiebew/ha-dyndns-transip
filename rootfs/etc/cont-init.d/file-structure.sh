#!/usr/bin/with-contenv bashio
# ==============================================================================
# Init folder & structures
# ==============================================================================
mkdir -p /data/workdir
mkdir -p /data/dyndnstransip


## Prepare TransIP RSA key
if bashio::config.exists 'privatekey'; then
      TRANSIP_API_KEY=$(bashio::config 'privatekey')
      echo "${TRANSIP_API_KEY}" | openssl rsa -out /data/transip-rsa.key
      chmod 600 /data/transip-rsa.key
fi