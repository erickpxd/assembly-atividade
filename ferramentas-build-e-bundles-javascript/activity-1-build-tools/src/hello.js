function greeting(name = "Build Tools") {
  return `Hello ${name}`;
}

if (require.main === module) {
  console.log(greeting());
}

module.exports = { greeting };
