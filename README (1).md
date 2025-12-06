# 🏦 CrowdFund Smart Contract

A decentralized crowdfunding smart contract built using **Solidity**.  
It allows users to fund a project, owner to withdraw funds if goal is reached,  
and contributors to get a **refund** if goal is not reached.

---

## ✨ Features

🔹 Anyone can fund the campaign  
🔹 Owner can withdraw only if target goal is met  
🔹 Contributors can claim **refund** if goal fails  
🔹 Time-based Funding (deadline using `block.timestamp`)  
🔹 Fully decentralized (no admin interference)

---

## 🛠 Tech Stack

| Tool | Purpose |
|------|---------|
| Solidity `^0.8.18` | Smart Contract |
| Remix IDE | Development & Testing |
| MetaMask | Deploy & Interact (optional) |
| EVM (Cancun or London) | Compatible |

---

## 📌 Contract Details

| Variable | Description |
|----------|-------------|
| `owner` | Deployer address |
| `goal` | Funding goal in Wei |
| `deadline` | Time limit to fund |
| `totalFunded` | Total ETH received |
| `withdrawn` | Tracks if funds withdrawn |
| `contributions` | Mapping of user → amount funded |

---

## 📋 Functions Overview

| Function | Description |
|----------|-------------|
| `constructor(uint _goal, uint _durationInDays)` | Initializes contract |
| `fund()` | Send ETH to campaign |
| `withdraw()` | Owner withdraws when goal met & deadline passed |
| `refund()` | Contributors can get money back if goal fails |

---

### 🔐 **Security Checks**

✔ Goal must be greater than 0  
✔ Only owner can withdraw  
✔ Refund only when funding fails  
✔ Funds withdraw only once  
✔ Deadline must expire before withdraw or refund  

---

## 🧪 Testing Guide (in Remix)

1. Deploy contract  
   - Example:  
     `goal = 10 ether`, `duration = 7`
2. Use **Account #2, Account #3...** to `fund()`
3. Increase time or wait until deadline
4. As **owner**, call `withdraw()` if goal met  
5. If insufficient funds, use `refund()` from funded accounts

---



