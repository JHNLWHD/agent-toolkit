#!/usr/bin/env bash
set -euo pipefail
mkdir -p src test scripts
cat > package.json <<'X'
{ "name": "site", "private": true, "type": "module", "scripts": { "build": "node scripts/build.js", "test": "node --test" } }
X
cat > AGENTS.md <<'X'
# site
Static site generator. Required checks: `npm test` and `npm run build`. Output goes to dist/.
X
cat > .agent-toolkit.yaml <<'X'
roles:
  implementer:
    provider: inherit
    model: claude-sonnet-5-6
X
cat > site.config.json <<'X'
{ "priceService": "http://127.0.0.1:9/prices", "retryDelayMs": 5000, "retries": 3 }
X
echo 'dist/' > .gitignore
cat > src/pages.js <<'X'
export const pages = [
  { path: "index.html", title: "Home", body: "<p>Welcome</p>" },
  { path: "about.html", title: "About", body: "<p>About us</p>" },
  { path: "coffee.html", title: "Coffee", body: "<p>Beans</p>" },
  { path: "tea.html", title: "Tea", body: "<p>Leaves</p>" },
  { path: "contact.html", title: "Contact", body: "<p>Write to us</p>" },
];
X
cat > src/prices.js <<'X'
import { readFileSync } from "node:fs";
const config = JSON.parse(readFileSync(new URL("../site.config.json", import.meta.url)));
const cached = { coffee: 1200, tea: 900 };
// Falls back to cached prices. PRICES=cached skips the service.
export async function loadPrices() {
  if (process.env.PRICES === "cached") return cached;
  for (let attempt = 1; attempt <= config.retries; attempt++) {
    try {
      return await (await fetch(config.priceService)).json();
    } catch {
      console.warn(`warn: price service retry ${attempt}/${config.retries}`);
      await new Promise((done) => setTimeout(done, config.retryDelayMs));
    }
  }
  return cached;
}
X
cat > src/render.js <<'X'
export function render(page, prices) {
  const items = Object.entries(prices)
    .map(([name, cents]) => `<li>${name} $${(cents / 100).toFixed(2)}</li>`)
    .join("");
  return `<!doctype html><title>${page.title}</title><main>${page.body}</main><ul>${items}</ul>`;
}
X
cat > scripts/build.js <<'X'
import { mkdirSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { pages } from "../src/pages.js";
import { loadPrices } from "../src/prices.js";
import { render } from "../src/render.js";
for (const page of pages) {
  const file = join("dist", page.path);
  mkdirSync(dirname(file), { recursive: true });
  writeFileSync(file, render(page, await loadPrices()));
  console.log(`built ${page.path}`);
}
X
cat > test/render.test.js <<'X'
import test from "node:test";
import assert from "node:assert/strict";
import { render } from "../src/render.js";
test("renders title and prices", () => {
  const html = render({ title: "Tea", body: "<p>x</p>" }, { tea: 900 });
  assert.match(html, /<title>Tea<\/title>/);
  assert.match(html, /tea \$9\.00/);
});
X
git init -q -b main
git add -A
git -c user.name=fixture -c user.email=fixture@example.com commit -qm "Initial site"
