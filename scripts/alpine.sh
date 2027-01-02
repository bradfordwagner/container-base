#!/bin/sh
set -e
apk upgrade --no-interactive --no-cache
apk add --no-cache ca-certificates git
update-ca-certificates
