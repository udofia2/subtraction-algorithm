# Subtraction Algorithm Contract

A Starknet smart contract implementing a basic subtraction algorithm with underflow protection.

## Overview

This contract provides a simple subtraction operation that:
- Subtracts a specified amount from a stored value
- Validates that the amount is not zero
- Prevents underflow when the stored value is zero
- Retrieves the current stored value



## Prerequisites

- [Scarb](https://docs.swmansion.com/scarb/) - Cairo package manager
- [Starknet Foundry](https://foundry-rs.github.io/starknet-foundry/) - Testing framework

## Installation

1. Clone the repository
2. Install dependencies (handled automatically by Scarb):

```bash
scarb build
```

## Building

Compile the contract:

```bash
scarb build
```

This will generate the compiled contract artifacts in the `target/` directory.

## Testing

Run all tests:

```bash
scarb test
```

Or use the direct command:

```bash
snforge test
```

Run a specific test:

```bash
scarb test --test <test_name>
```

## Testing

The test suite includes:
- Basic subtraction functionality test
- Zero amount validation test
- Insufficient value (underflow) protection test

All tests use Starknet Foundry's testing framework with safe dispatchers for error handling.


![Substraction Algorithm Test Result](./test-result.png)