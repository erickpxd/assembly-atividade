import {
  applyDiscount,
  calculateInventoryTotal,
  calculateTotalStock,
  findProductById,
  increasePrices,
  listAvailable,
  listProductsByCategory,
  products,
  updateStock,
} from "./products";

console.log(listAvailable(products));
console.log(applyDiscount(products[0], 10));
console.log(`total calculado: ${calculateInventoryTotal(products)}`);
console.log(findProductById(products, 3));
console.log(listProductsByCategory(products, "Peripherals"));
console.log(increasePrices(products, 10));
console.log(updateStock(products, 2, 5));
console.log(calculateTotalStock(products));
