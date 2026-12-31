#!/usr/bin/env bash
##
##  RAEL fork configuration for termux-packages.
##  Overrides Termux paths for applicationId com.rael.dev.
##  Source this file before running build scripts.
##

set -e

# --- App identity ---
TERMUX__NAME="RAEL"
TERMUX__LNAME="${TERMUX__NAME,,}"
TERMUX__UNAME="${TERMUX__NAME^^}"
TERMUX__INTERNAL_NAME="rael"
TERMUX__INTERNAL_NAME_REGEX="^[a-z0-9][a-z0-9_-]+[a-z0-9]$"
TERMUX__INTERNAL_NAME___MAX_LEN=7

# --- Repositories ---
TERMUX__REPOS_HOST_ORG_NAME="rael"
TERMUX__REPOS_HOST_ORG_URL="https://github.com/rael"

# --- App package name (applicationId) ---
TERMUX_APP__PACKAGE_NAME="com.rael.dev"
TERMUX_APP_PACKAGE="$TERMUX_APP__PACKAGE_NAME"

# --- App data directory ---
TERMUX_APP__DATA_DIR="/data/data/$TERMUX_APP__PACKAGE_NAME"

# --- Project subdirectory ---
TERMUX__PROJECT_SUBDIR="$TERMUX__INTERNAL_NAME"
TERMUX__PROJECT_DIR="$TERMUX_APP__DATA_DIR/$TERMUX__PROJECT_SUBDIR"

# --- Core directory ---
TERMUX__CORE_SUBDIR="core"
TERMUX__CORE_DIR="$TERMUX__PROJECT_DIR/$TERMUX__CORE_SUBDIR"

# --- Apps directory ---
TERMUX__APPS_SUBDIR="app"
TERMUX__APPS_DIR="$TERMUX__PROJECT_DIR/$TERMUX__APPS_SUBDIR"

# --- Rootfs directory ---
TERMUX__ROOTFS_SUBDIR="files"
TERMUX__ROOTFS="$TERMUX_APP__DATA_DIR/$TERMUX__ROOTFS_SUBDIR"

# --- Prefix directory ---
TERMUX__PREFIX_SUBDIR="usr"
[[ "$TERMUX__ROOTFS" != "/" ]] && TERMUX__PREFIX="$TERMUX__ROOTFS${TERMUX__PREFIX_SUBDIR:+"/$TERMUX__PREFIX_SUBDIR"}" || \
    TERMUX__PREFIX="/$TERMUX__PREFIX_SUBDIR"
TERMUX_PREFIX="$TERMUX__PREFIX"
TERMUX__PREFIX_CLASSICAL="$TERMUX__PREFIX"
TERMUX_PREFIX_CLASSICAL="$TERMUX__PREFIX"

# --- Bootstrap settings ---
TERMUX_BOOTSTRAP__BOOTSTRAP_SECOND_STAGE_SUBDIR="second-stage"
TERMUX_BOOTSTRAP__BOOTSTRAP_SECOND_STAGE_DIR="$TERMUX__PROJECT_SYSTEM_CONFIG_DIR/$TERMUX_BOOTSTRAP__BOOTSTRAP_SECOND_STAGE_SUBDIR"
TERMUX_BOOTSTRAP__BOOTSTRAP_SECOND_STAGE_ENTRY_POINT_SUBFILE="termux-bootstrap-second-stage.sh"

# --- Repo URLs for rael packages ---
TERMUX__REPOS_HOST_ORG_URL="https://github.com/rael"

export TERMUX__NAME TERMUX__LNAME TERMUX__UNAME TERMUX__INTERNAL_NAME
export TERMUX_APP__PACKAGE_NAME TERMUX_APP__DATA_DIR TERMUX__ROOTFS TERMUX__PREFIX TERMUX_PREFIX

echo "[rael-config] Configured for com.rael.dev"
echo "[rael-config] TERMUX__PREFIX=$TERMUX__PREFIX"
