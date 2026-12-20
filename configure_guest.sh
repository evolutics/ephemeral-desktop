#!/bin/bash

set -o errexit -o nounset -o pipefail

snap refresh

ufw default deny incoming
ufw default deny outgoing
ufw allow out domain
ufw allow out http
ufw allow out https
ufw allow out ntp
