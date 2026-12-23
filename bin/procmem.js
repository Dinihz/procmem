#!/usr/bin/env node
const { getAllProcesses, findProcessesByName } = require("../src/proc");
const { formatMemory, formatTable } = require("../src/format");
const { version } = require("../package.json");

const HELP = `procmem v${version} - process memory monitor for Linux

Usage:
  procmem <process-name>   Total RAM (VmRSS) used by all processes with that name
  procmem --all            List every process, sorted by memory
  procmem --help           Show this help
  procmem --version        Show the version

Examples:
  procmem node
  procmem firefox
  procmem --all | head -20`;

async function main(argv) {
  const arg = argv[0];

  if (process.platform !== "linux") {
    console.error("procmem only works on Linux (it reads /proc).");
    return 1;
  }

  if (!arg || arg === "-h" || arg === "--help") {
    console.log(HELP);
    return arg ? 0 : 1;
  }

  if (arg === "-v" || arg === "--version") {
    console.log(version);
    return 0;
  }

  if (arg === "-a" || arg === "--all") {
    const processes = await getAllProcesses();
    processes.sort((a, b) => b.memory - a.memory);
    console.log(formatTable(processes));
    return 0;
  }

  const matches = await findProcessesByName(arg);
  if (matches.length === 0) {
    console.error(`${arg} process not found.`);
    return 1;
  }

  const total = matches.reduce((acc, p) => acc + p.memory, 0);
  console.log(`===== PROCMEM =====
 Process: ${arg}
 PIDs:    ${matches.length}
 Memory:  ${formatMemory(total)}
===================`);
  return 0;
}

main(process.argv.slice(2))
  .then((code) => {
    process.exitCode = code;
  })
  .catch((err) => {
    console.error("procmem:", err.message);
    process.exitCode = 1;
  });
