const fs = require("node:fs/promises");

const PROC = "/proc";

async function listPids() {
  const entries = await fs.readdir(PROC);
  return entries.filter((entry) => /^\d+$/.test(entry));
}

async function readName(pid) {
  try {
    const raw = await fs.readFile(`${PROC}/${pid}/comm`, "utf8");
    return raw.trim();
  } catch {
    return null;
  }
}

async function readMemoryKb(pid) {
  try {
    const status = await fs.readFile(`${PROC}/${pid}/status`, "utf8");
    const line = status.split("\n").find((l) => l.startsWith("VmRSS:"));
    if (!line) return 0;
    return Number(line.split(/\s+/)[1]) || 0;
  } catch {
    return 0;
  }
}

async function getAllProcesses() {
  const pids = await listPids();
  const processes = await Promise.all(
    pids.map(async (pid) => {
      const name = await readName(pid);
      if (name === null) return null;
      const memory = await readMemoryKb(pid);
      return { pid: Number(pid), name, memory };
    }),
  );
  return processes.filter(Boolean);
}

async function findProcessesByName(name) {
  const all = await getAllProcesses();
  return all.filter((p) => p.name === name);
}

module.exports = {
  listPids,
  readName,
  readMemoryKb,
  getAllProcesses,
  findProcessesByName,
};
