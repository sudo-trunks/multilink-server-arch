#!/bin/bash
# The phone lists this PC by the HOSTNAME variable. Bash sets it to the system
# hostname; write a different name to ~/.config/multilink-server/name to override it.
name_file="${XDG_CONFIG_HOME:-$HOME/.config}/multilink-server/name"
[[ -s $name_file ]] && HOSTNAME=$(<"$name_file")
export HOSTNAME
exec /usr/lib/multilink-server/MultiLinkServer "$@"
