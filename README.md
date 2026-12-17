# EIP-712 — Typed Structured Data Signing

**Assignment 12 | Blockchain & Smart Contract Development**

## Overview

A simple implementation of EIP-712 structured data signing and signer recovery using ethers.js.

The project demonstrates how an Ethereum wallet can sign structured payment data using domain separation and recover the signer's address from the generated signature.

## Technologies

- JavaScript
- Node.js
- ethers.js
- EIP-712

## Setup

Requires Node.js 20.6 or newer.

Install dependencies:

```bash
npm install
```

Copy `.env.example` to `.env` and configure your test wallet's private key.

Run the signing script:

```bash
npm run sign
```

## Payment Structure

| Field | Type |
|---|---|
| to | address |
| amount | uint256 |
| nonce | uint256 |

## Core Functions

| Function | Purpose |
|---|---|
| `ethers.Wallet()` | Loads an existing Ethereum wallet |
| `signTypedData()` | Signs structured data using EIP-712 |
| `verifyTypedData()` | Recovers the signer's address |

## Expected Output

- Original wallet address
- Structured payment data
- Complete signature
- Recovered wallet address

## Key Concepts

- Structured data signing
- Domain separation
- Off-chain signature generation
- Signer recovery

Signing and recovery are performed entirely off-chain without requiring gas fees, an RPC connection or smart contract deployment.

The recipient and verifying contract addresses are illustrative examples. No actual payment is executed.

Private keys must remain local and must never be committed to GitHub.

## Author

**Muhammad Sameer**

Blockchain & Smart Contract Development
