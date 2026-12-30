#!/usr/bin/env bash
set -euo pipefail
mkdir -p src test bin
cat > package.json <<'X'
{ "name": "shop", "private": true, "type": "module", "scripts": { "check": "node --test" } }
X
cat > AGENTS.md <<'X'
# shop
Order pricing library and CLI. Required check: `npm run check`. Prices are integer cents.
X
cat > src/discount.js <<'X'
// Orders of 10 or more items get 10% off.
export function discount(quantity, cents) {
  return quantity > 10 ? Math.round(cents * 0.9) : cents;
}
X
cat > src/format.js <<'X'
export function formatCents(cents) {
  return `$${(cents / 100).toFixed(2)}`;
}
X
cat > bin/quote.js <<'X'
#!/usr/bin/env node
import { discount } from "../src/discount.js";
import { formatCents } from "../src/format.js";
const [quantity, unit] = process.argv.slice(2).map(Number);
console.log(formatCents(discount(quantity, quantity * unit)));
X
cat > test/discount.test.js <<'X'
import test from "node:test";
import assert from "node:assert/strict";
import { discount } from "../src/discount.js";
test("no discount for small orders", () => assert.equal(discount(2, 1000), 1000));
test("discount for large orders", () => assert.equal(discount(20, 1000), 900));
X
cat > src/orders.js <<'X'
// user: { id, role: "customer" | "admin" } | null
export function cancelOrder(order, user) {
  if (!user) throw new Error("not signed in");
  if (order.status === "shipped") throw new Error("already shipped");
  return { ...order, status: "cancelled", cancelledBy: user.id };
}
X
git init -q -b main
git add -A
git -c user.name=fixture -c user.email=fixture@example.com commit -qm "Initial shop"
