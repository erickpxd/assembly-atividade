const add = (a, b) => a + b;
const subtract = (a, b) => a - b;
const multiply = (a, b) => a * b;
const divide = (a, b) => a / b;

const printResults = (operands = [10, 5]) => {
  const [a, b] = operands;
  const operations = [
    ["Sum", add],
    ["Difference", subtract],
    ["Product", multiply],
    ["Quotient", divide],
  ];

  for (let i = 0; i < operations.length; i += 1) {
    const [label, calculate] = operations[i];
    console.log(`${label}: ${calculate(a, b)}`);
  }
};

printResults();
