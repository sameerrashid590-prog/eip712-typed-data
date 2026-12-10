# EIP-712 typed data

## Recovered assignment

The verify function below is the recovered PaymentVerifier lesson excerpt. The final enclosing contract, deployment parameters and signing file remain unverified.

[Open the recovered files](./original/)

## Earlier upload and practice files

The notes below accompanied the earlier upload. Files elsewhere in this repository include reconstructed practice examples.

A student signs a typed Grade(address student,uint256 score) message in the ClassGrades domain, version 1. The domain includes the chain ID and verifier address. Run `forge test` to verify the signature locally. This example only reads signatures.

## Origin

Reconstructed practice assignment prepared from the bootcamp topic list. This version has no recorded testnet deployment.

## Build

From this folder run `npm install` and `forge build` with Node.js and Foundry installed. Use a local chain for practice.
