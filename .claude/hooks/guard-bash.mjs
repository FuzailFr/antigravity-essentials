#!/usr/bin/env node
import fs from "node:fs";

let raw = "";
try {
  raw = fs.readFileSync(0, "utf8");
} catch {
  process.exit(0);
}

let payload = {};
try {
  payload = JSON.parse(raw || "{}");
} catch {
  process.exit(0);
}

const cmd = String(payload?.tool_input?.command || "");
if (!cmd) process.exit(0);

const BLOCKED_PATTERNS = [
  /(?:^|\s|\/)(?:rm\s+-(?:[a-zA-Z]*r[a-zA-Z]*f|[a-zA-Z]*f[a-zA-Z]*r)|rm\s+-r\s+-f|rm\s+-Rf)/i,
  /\/bin\/rm\s+-rf/i,
  /bash\s+-c\s+['"].*rm\s+-rf/i,
  /\bfind\b.*-delete\b/i,
  /\bgit\b.*\bpush\b.*(?:--force(?:-with-lease)?|\s-f(?:\s|$))/i,
  /\bgit\s+-C\b.*\bpush\b.*--force/i,
  /\bgit\s+reset\s+--hard\b/i,
  /\bgit\s+clean\s+-fdx\b/i,
  /(?:^|\s|;|&&|\|)sudo\b/i,
  /\bchmod\s+-R\s+777\b/i,
  /(?:^|\s)dd\s+if=/i,
  /\bmkfs(?:\.[a-z0-9]+)?\b/i,
  /\bcurl\b.*\|\s*(?:sh|bash)\b/i,
  /\bterraform\s+destroy\b/i,
  /\bkubectl\s+delete\b/i,
  /\bnpm\s+publish\b/i,
  /\bDROP\s+TABLE\b/i,
];

for (const pattern of BLOCKED_PATTERNS) {
  if (pattern.test(cmd)) {
    console.error(`[guard-bash] Blocked destructive command matching ${pattern}`);
    process.exit(2);
  }
}

process.exit(0);
