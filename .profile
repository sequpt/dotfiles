#!/bin/sh
# shellcheck disable=SC1091 # Not following
# - Executed by the command interpreter for login shells.
# - Sourced by `~/.xsessionrc` during X session startup.
# - Not read by bash if either `~/.bash_profile` or `~/.bash_login` exists.

# Source `$HOME/.bashrc` if run by bash.
if [ -n "$BASH_VERSION" ]; then
    if [ -f "$HOME/.bashrc" ]; then
    . "$HOME/.bashrc"
    fi
fi

# Set the `XDG_*` environment variables to the default values suggested by the
# XDG Base Directory Specification. `XDG_RUNTIME_DIR` is set by `pam_systemd`.
# See: https://specifications.freedesktop.org/basedir-spec/latest/
XDG_CACHE_HOME="${XDG_CACHE_HOME:-"$HOME/.cache"}"; export XDG_CACHE_HOME
XDG_CONFIG_DIRS="${XDG_CONFIG_DIRS:-"/etc/xdg"}"; export XDG_CONFIG_DIRS
XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-"$HOME/.config"}"; export XDG_CONFIG_HOME
XDG_DATA_DIRS="${XDG_DATA_DIRS:-"/usr/local/share/:/usr/share/"}"; export XDG_DATA_DIRS
XDG_DATA_HOME="${XDG_DATA_HOME:-"$HOME/.local/share"}"; export XDG_DATA_HOME
XDG_STATE_HOME="${XDG_STATE_HOME:-"$HOME/.local/state"}"; export XDG_STATE_HOME

# Append `$HOME/.local/bin` to `$PATH`.
# `PATH` must not end with a colon (`:`) to prevent the shell from looking in
# the current directory if the binary isn't found in the previous paths.
if [ -d "$HOME/.local/bin" ]; then
    export PATH="$PATH:$HOME/.local/bin"
fi

# Append `$XDG_DATA_HOME/man` to `$MANPATH`.
# If `$MANPATH` starts wit a colon (`:`), it is appended to the default search
# path.
if [ -d "$XDG_DATA_HOME/man" ]; then
    export MANPATH=":$XDG_DATA_HOME/man"
fi

# Append `$HOME/.local/lib/pkgconfig` to `$PKG_CONFIG_PATH`.
# `pkg-config` will search for `*.pc` files in its default directories after
# searching in `$PKG_CONFIG_PATH`.
if [ -d "$HOME/.local/lib/pkgconfig" ]; then
    export PKG_CONFIG_PATH="$PKG_CONFIG_PATH:$HOME/.local/lib/pkgconfig"
fi

# Docker
if [ -d "$XDG_CONFIG_HOME/docker" ]; then
    export DOCKER_CONFIG="$XDG_CONFIG_HOME/docker"
fi
