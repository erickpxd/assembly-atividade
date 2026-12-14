export function totalInCents(prices) {
  return prices.reduce((total, price) => total + price, 0);
}
