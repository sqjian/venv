#!/usr/bin/env bash

set -eo pipefail

export DEBIAN_FRONTEND=noninteractive

apt-get install -y --no-install-recommends openssh-server
install -d -m 0755 /run/sshd
