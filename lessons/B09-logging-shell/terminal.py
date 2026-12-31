#!/usr/bin/env python3
"""Print what a terminal shows for a captured shell session.

The Zephyr shell draws with VT100 commands: before a log line it moves the
cursor back over its prompt (ESC[8D) and clears to the end (ESC[J), then
prints the line and the prompt again. Applied here line by line: ESC[nD
moves back n columns, ESC[nC forward, ESC[J and ESC[K clear to the end of
the line, a carriage return goes to column 0; colours (ESC[...m) are
dropped. Usage: terminal.py RAW > SCREEN
"""
import re
import sys

TOKEN = re.compile(r"\x1b\[([0-9;]*)([A-Za-z])|(.)", re.S)


def screen(text: str) -> str:
    lines = []
    for raw in text.split("\n"):
        buf: list[str] = []
        cur = 0
        for m in TOKEN.finditer(raw):
            arg, cmd, ch = m.groups()
            if ch is not None:
                if ch == "\r":
                    cur = 0
                    continue
                if cur < len(buf):
                    buf[cur] = ch
                else:
                    buf.extend(" " * (cur - len(buf)))
                    buf.append(ch)
                cur += 1
            elif cmd == "D":
                cur = max(0, cur - int(arg or 1))
            elif cmd == "C":
                cur += int(arg or 1)
            elif cmd in "JK":
                del buf[cur:]
            elif cmd != "m":
                print(f"terminal.py: ignored ESC[{arg}{cmd}", file=sys.stderr)
        lines.append("".join(buf).rstrip())
    return "\n".join(lines)


if __name__ == "__main__":
    # newline="": keep the carriage returns (universal newlines would turn
    # the shell's "\r\r\n" into two line ends).
    with open(sys.argv[1], encoding="utf-8", errors="replace", newline="") as f:
        sys.stdout.write(screen(f.read()))
