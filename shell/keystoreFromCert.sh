#!/bin/bash

CERT_PATH=/etc/letsencrypt/etc/live/pi2world.ddnss.eu
CERT_ALIAS=pi2world.ddnss.eu_letsencrypt
PKCS_FILENAME=pkcs.p12
PKCS_PW='mysecurepkcspw'
KEYSTORE_FILENAME=keystore.jks
KEYSTORE_PW='mysupersecurepw'

# generate PKCS12 file
openssl pkcs12 -export -in $CERT_PATH/fullchain.pem -inkey $CERT_PATH/privkey.pem -out $PKCS_FILENAME -name $CERT_ALIAS -passout pass:$PKCS_PW

# delete existing entry in Java keystore
keytool -delete -keystore $KEYSTORE_FILENAME -alias $CERT_ALIAS -storepass $KEYSTORE_PW

# add new Java keystore entry from PKCS12 file
keytool -importkeystore -deststorepass $KEYSTORE_PW -destkeypass $KEYSTORE_PW -destkeystore $KEYSTORE_FILENAME -srckeystore $PKCS_FILENAME -srcstoretype PKCS12 -srcstorepass $PKCS_PW -alias $CERT_ALIAS

rm $PKCS_FILENAME
