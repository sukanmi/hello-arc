## Foundry

**Foundry is a blazing fast, portable and modular toolkit for Ethereum application development written in Rust.**

Foundry consists of:

- **Forge**: Ethereum testing framework (like Truffle, Hardhat and DappTools).
- **Cast**: Swiss army knife for interacting with EVM smart contracts, sending transactions and getting chain data.
- **Anvil**: Local Ethereum node, akin to Ganache, Hardhat Network.
- **Chisel**: Fast, utilitarian, and verbose solidity REPL.

## Documentation

https://book.getfoundry.sh/

## Usage

### Build

```shell
$ forge build
```

### Test

```shell
$ forge test
```

### Format

```shell
$ forge fmt
```

### Gas Snapshots

```shell
$ forge snapshot
```

### Anvil

```shell
$ anvil
```

### Deploy

```shell
$ forge script script/Counter.s.sol:CounterScript --rpc-url <your_rpc_url> --private-key <your_private_key>
```

### Cast

```shell
$ cast <subcommand>
```

### Help

```shell
$ forge --help
$ anvil --help
$ cast --help
```
# Arc Builder Reputation Tracker

A Solidity smart contract for tracking and rewarding builder contributions on the **Arc Network Testnet**.  
This contract allows builders to register, accumulate reputation points, and have their contributions tracked on-chain.

---

## 🏗 Project Overview

- **Goal:** Reward and track builders’ contributions to the Arc Network Testnet.  
- **Admin:** The contract deployer can award points for verified contributions.  
- **Builder:** Anyone can register and accumulate reputation points.  
- **Transparency:** All scores are publicly viewable on-chain.

---

## ⚡ Features

- Register builders with `registerBuilder(string name)`  
- Award contribution points with `addContribution(address builder, uint256 points)`  
- View builder reputation with `getReputation(address builder)`  
- List all registered builders with `getAllBuilders()`  

---

## 📂 Project Structure

