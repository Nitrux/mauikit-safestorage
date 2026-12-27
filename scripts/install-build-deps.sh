#!/usr/bin/env bash

# SPDX-License-Identifier: BSD-3-Clause
# Copyright 2025-2026 <Nitrux Latinoamericana S.C. <hello@nxos.org>>


# -- Exit on errors.

set -euo pipefail


# -- Check if running as root.

if [ "$EUID" -ne 0 ]; then
    exec sudo bash "$0" "$@"
fi
APT_COMMAND="apt"


# -- Install build packages.

$APT_COMMAND update -q
$APT_COMMAND install -qy --no-install-recommends \
    build-essential \
    cmake \
    extra-cmake-modules \
    curl \
    gettext \
    gnupg2 \
    git \
    libkf6coreaddons-dev \
    libkf6i18n-dev \
    qt6-base-dev \
    qt6-base-dev-tools


# -- Add package from our repository.

mkdir -p /etc/apt/keyrings

curl -fsSL https://packagecloud.io/nitrux/mauikit/gpgkey | gpg --dearmor -o /etc/apt/keyrings/nitrux-mauikit.gpg

cat <<EOF > /etc/apt/sources.list.d/nitrux-mauikit.sources
Types: deb
Description: Nitrux MauiKit Repo
URIs: https://packagecloud.io/nitrux/mauikit/debian/
Suites: duke
Components: main
Signed-By: /etc/apt/keyrings/nitrux-mauikit.gpg
Enabled: yes
EOF

$APT_COMMAND update -q
$APT_COMMAND install -y --no-install-recommends \
    mauikit
