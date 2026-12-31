#!/usr/bin/env bash
##
##  Generate RAEL bootstrap archives for com.rael.dev.
##  Bootstrap minimal: aarch64 only, bash + coreutils + apt and their dependencies.
##  Compiled from sources via build-bootstraps.sh (no precompiled com.termux debs).
##  Overrides TERMUX_APP_PACKAGE_NAME then delegates to build-bootstraps.sh.
##

set -e

export TERMUX_APP__PACKAGE_NAME="com.rael.dev"
export TERMUX__NAME="RAEL"
export TERMUX__LNAME="rael"
export TERMUX__UNAME="RAEL"
export TERMUX__INTERNAL_NAME="rael"
export TERMUX_BOOTSTRAP_MINIMAL="true"

SCRIPTDIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

exec "${SCRIPTDIR}/build-bootstraps.sh" --architectures aarch64 "$@"
