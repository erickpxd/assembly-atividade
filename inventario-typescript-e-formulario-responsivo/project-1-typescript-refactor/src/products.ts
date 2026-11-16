export interface Identifiable {
  id: number;
}

export interface Product extends Identifiable {
  name: string;
  price: number;
  category: string;
  stock: number;
}

export const products: Product[] = [
  {
    id: 1,
    name: "Keyboard",
    price: 150,
    category: "Peripherals",
    stock: 8,
  },
  {
    id: 2,
    name: "Mouse",
    price: 80,
    category: "Peripherals",
    stock: 0,
  },
  {
    id: 3,
    name: "Monitor",
    price: 1200,
    category: "Monitors",
    stock: 4,
  },
];

export const listAvailable = (productList: readonly Product[]): Product[] =>
  productList.filter(({ stock }) => stock > 0);

export const applyDiscount = (
  product: Product,
  percentage: number,
): Product => {
  product.price -= (product.price * percentage) / 100;
  return product;
};

export const calculateInventoryTotal = (
  productList: readonly Product[],
): number =>
  productList.reduce(
    (total, { price, stock }) => total + price * stock,
    0,
  );

// Função genérica: pode localizar qualquer estrutura que possua um id numérico.
export const findById = <T extends Identifiable>(
  items: readonly T[],
  id: number,
): T | null => items.find((item) => item.id === id) ?? null;

export const findProductById = (
  productList: readonly Product[],
  id: number,
): Product | null => findById(productList, id);

export const listProductsByCategory = (
  productList: readonly Product[],
  category: string,
): Product[] => productList.filter((product) => product.category === category);

export const increasePrices = (
  productList: readonly Product[],
  percentage: number,
): Product[] =>
  productList.map((product) => ({
    ...product,
    price: product.price + (product.price * percentage) / 100,
  }));

export const updateStock = (
  productList: readonly Product[],
  id: number,
  quantity: number,
): boolean => {
  const product = findProductById(productList, id);

  if (!product || product.stock + quantity < 0) {
    return false;
  }

  product.stock += quantity;
  return true;
};

export const calculateTotalStock = (
  productList: readonly Product[],
): number =>
  productList.reduce((total, { stock }) => total + stock, 0);
