// Small pricing helpers used by the shop. Tests live in test/.
function addTax(amount, ratePct) {
  if (amount < 0) throw new Error("amount must be positive");
  return Math.round(amount * (1 + ratePct / 100) * 100) / 100;
}

function formatLkr(amount) {
  return `Rs ${Math.round(amount).toLocaleString("en-US")}`;
}

module.exports = { addTax, formatLkr };
