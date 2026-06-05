/** Jest config for coverage: scoped collectCoverageFrom (see test/coverage-scope.json). */
const baseJest = require('./package.json').jest;
const scope = require('./test/coverage-scope.json');

module.exports = {
  ...baseJest,
  collectCoverageFrom: [...scope.includes, ...scope.excludes],
  coverageThreshold: {
    global: {
      branches: 80,
      functions: 80,
      lines: 80,
      statements: 80,
    },
  },
};
