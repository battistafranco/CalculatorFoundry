# CalculatorFoundry

A simple calculator smart contract written in Solidity and tested with [Foundry](https://book.getfoundry.sh/).

## Contract

[`src/Calculator.sol`](src/Calculator.sol) stores the last computed value in `result` and an `admin` address, both set in the constructor (`initialValue_`, `admin_`). The admin cannot be the zero address.

| Function | Access | Behavior |
| --- | --- | --- |
| `add(a_, b_)` | Anyone | Returns `a_ + b_`. Reverts on overflow. |
| `subtract(a_, b_)` | Anyone | Returns `a_ - b_`. Reverts if `b_ > a_`. |
| `multiply(a_, b_)` | Anyone | Returns `a_ * b_`. Reverts on overflow. |
| `divide(a_, b_)` | Admin only | Returns `a_ / b_` (integer division). |

Each operation updates `result` and emits an event: `Addition`, `Subtraction`, `Multiplication` or `Division`.

Dividing by zero does **not** revert: `divide` returns `0`, leaves `result` unchanged and emits no event.

## Getting started

Requires [Foundry](https://book.getfoundry.sh/getting-started/installation). Clone with submodules to get `forge-std`:

```shell
git clone --recurse-submodules https://github.com/battistafranco/CalculatorFoundry.git
cd CalculatorFoundry
forge build
```

## Tests

[`test/Calculator.t.sol`](test/Calculator.t.sol) contains unit tests for each operation, revert and access control cases, and a fuzz test for `divide` (256 runs).

```shell
forge test
forge coverage
```

## Deploy

```shell
forge create src/Calculator.sol:Calculator \
  --rpc-url <your_rpc_url> \
  --interactive \
  --broadcast \
  --constructor-args <initial_value> <admin_address>
```

`--interactive` prompts for the private key, so it does not end up in your shell history.

## License

MIT, as declared by the SPDX identifier in the source files.
