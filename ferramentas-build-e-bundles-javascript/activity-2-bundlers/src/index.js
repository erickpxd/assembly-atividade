import { reportKey } from "./labels.js";
import { totalInCents } from "./summary.js";

const title = "Weekly Build Report";
const prices = [650, 900, 600];
const total = (totalInCents(prices) / 100).toFixed(2);

console.log(title);
console.log(`Key: ${reportKey(title)}`);
console.log(`Items: ${prices.length} | Total: $${total}`);
