const test = require("node:test");
const assert = require("node:assert");
const { addTax, formatLkr } = require("../app/prices");

test("adds tax", () => assert.strictEqual(addTax(100, 18), 118));
test("rounds to cents", () => assert.strictEqual(addTax(9.99, 18), 11.79));
test("rejects negative amounts", () => assert.throws(() => addTax(-1, 18)));
test("formats rupees", () => assert.strictEqual(formatLkr(1498), "Rs 1,498"));
