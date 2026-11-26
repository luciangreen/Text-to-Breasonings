#!/bin/sh
# Prints a Prolog stack limit, such as 40G, that this machine can hold.
#
# Usage: stack_limit.sh WANTED_GB   (for example: stack_limit.sh 40)
#
# The scripts used to ask for 40G or 54G on every machine. On a machine with
# less memory, Prolog could then fill all memory before stopping. This gives
# the wanted size, or three quarters of the machine's memory if that is less
# (at least 1G). Set T2B_STACK_LIMIT (for example 64G) to use your own value.
wanted=${1:-40}
if [ -n "$T2B_STACK_LIMIT" ]; then echo "$T2B_STACK_LIMIT"; exit 0; fi
bytes=""
if [ -r /proc/meminfo ]; then
  kb=$(awk '/^MemTotal:/ {print $2}' /proc/meminfo)
  [ -n "$kb" ] && bytes=$((kb * 1024))
fi
if [ -z "$bytes" ] && command -v sysctl >/dev/null 2>&1; then
  bytes=$(sysctl -n hw.memsize 2>/dev/null)
fi
if [ -z "$bytes" ]; then echo "${wanted}G"; exit 0; fi
gb=$((bytes * 3 / 4 / 1073741824))
[ "$gb" -lt 1 ] && gb=1
if [ "$gb" -lt "$wanted" ]; then echo "${gb}G"; else echo "${wanted}G"; fi
