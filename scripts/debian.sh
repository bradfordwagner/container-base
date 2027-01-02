#!/bin/sh
set -e
apt-get update --error-on=any
DEBIAN_FRONTEND=noninteractive apt-get upgrade --with-new-pkgs -y
apt-get install -y ca-certificates git
rm -rf /var/lib/apt/lists/*
update-ca-certificates
