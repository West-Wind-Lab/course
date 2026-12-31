#!/bin/bash
# Run two native_sim builds of talk joined by a pseudo-terminal, like two
# boards joined by a UART line:
#
#   bash pair.sh ANSWER_BUILD ASK_BUILD [SECONDS]
#
# ANSWER_BUILD starts first: its uart_1 opens a pseudo-terminal and prints
# the terminal's name. ASK_BUILD then starts with its peer_tty on that
# terminal and runs SECONDS simulated seconds (default 1.5); ANSWER_BUILD
# one second more. Each program's output goes to run.txt in its build
# folder. Each runs on a terminal of its own (script), so its output is
# written line by line and keeps its order.
set -euo pipefail
answer=$1 ask=$2 seconds=${3:-1.5}
: > "$answer/run.txt"
script -qfec "$answer/zephyr/zephyr.exe --stop_at=$(awk "BEGIN { print $seconds + 1 }")" \
  /dev/null < /dev/null > "$answer/run.txt" &
pid=$!
pty=""
for _ in $(seq 100); do  # up to 5 s for the terminal's name
  # (on a terminal, native_sim puts colour codes before the line)
  pty=$(sed -n 's|.*uart_1 connected to pseudotty: \(/dev/[^[:space:]]*\).*|\1|p' \
    "$answer/run.txt")
  [ -n "$pty" ] && break
  sleep 0.05
done
if [ -z "$pty" ]; then
  echo "pair.sh: $answer printed no pseudo-terminal" >&2
  kill "$pid"
  exit 1
fi
script -qfec "$ask/zephyr/zephyr.exe --stop_at=$seconds --peer_tty_port=$pty" \
  /dev/null < /dev/null > "$ask/run.txt"
wait "$pid"
sed -i 's/\r$//' "$answer/run.txt" "$ask/run.txt"
