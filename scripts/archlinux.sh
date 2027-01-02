#!/bin/sh
set -e
pacman -Syu --noconfirm --needed --disable-sandbox ca-certificates-utils git
rm -rf /var/cache/pacman/pkg/*
update-ca-trust
