#!/bin/sh
# Exit the running Sway session.
# `swaymsg exit` == `sway exit`; `swaymsg` sends an IPC `exit` command.
exec swaymsg exit
