# listjit.py - prints LuaJIT listing and counts all opcodes in file.
# code generated using GPT-6 and modified/optimized by hand.

import subprocess
import sys

def eprint(s):
    print(s, file=sys.stderr)
    
argv = sys.argv
exit = sys.exit

if len(argv) != 2:
    eprint(f"usage: python3 listjit.py <FILE>")
    exit(2)

filename = argv[1]

command = [
    "luajit",
    "-O9",
    "-blgX",
    filename
]

try:
    result = subprocess.run(
        command,
        capture_output=True,
        text=True,
        errors="replace"
    )
except FileNotFoundError:
    eprint("error: luajit executable not found")
    exit(127)

stdout = result.stdout
stderr = result.stderr

# print LuaJIT output
sys.stdout.write(stdout)

if stdout and not stdout.endswith("\n"):
    print()

# print LuaJIT error output
if stderr:
    sys.stderr.write(stderr)

opcode_count = 0

for line in stdout.splitlines():
    if len(line) >= 4 and line[:4].isascii() and line[:4].isdigit():
        opcode_count += 1

if not stderr:
    print(f"TOTAL: {opcode_count}")

exit(result.returncode)

