const test = require("node:test");
const assert = require("node:assert");
const { formatMemory, formatTable } = require("../src/format");

test("formatMemory picks the right unit", () => {
  assert.strictEqual(formatMemory(512), "512 KB");
  assert.strictEqual(formatMemory(2048), "2.00 MB");
  assert.strictEqual(formatMemory(3 * 1024 * 1024), "3.00 GB");
});

test("formatTable aligns columns", () => {
  const out = formatTable([{ pid: 1, name: "systemd", memory: 2048 }]);
  assert.match(out, /^PID\s+NAME\s+MEMORY\n1\s+systemd\s+2\.00 MB$/);
});
