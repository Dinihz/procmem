# procmem

Tiny CLI that shows how much RAM a process uses on Linux, reading `/proc` directly (no dependencies).

## Install

```bash
npm install -g procmem
# or run without installing
npx procmem node
```

Requires Linux and Node.js 18+.

## Usage

```bash
procmem <process-name>   # total RAM (VmRSS) of all processes with that name
procmem --all            # every process, sorted by memory
procmem --help
procmem --version
```

Example:

```
$ procmem firefox
===== PROCMEM =====
 Process: firefox
 PIDs:    12
 Memory:  1.84 GB
===================
```

## How it works

- Lists the numeric folders in `/proc` (one per PID)
- Reads `/proc/<pid>/comm` for the name
- Reads `VmRSS` from `/proc/<pid>/status` for the real RAM in use

Study notes in [`docs/`](docs/).

## License

MIT
