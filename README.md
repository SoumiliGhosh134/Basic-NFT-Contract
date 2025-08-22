# Basic NFT Contract

## Project Description

A simple Non-Fungible Token (NFT) smart contract built on the Stacks blockchain using Clarity. This contract implements core NFT functionality including minting new tokens with custom metadata and transferring ownership between users. The contract follows basic NFT standards and provides a foundation for creating unique digital assets on the blockchain.

## Project Vision

To provide a clean, secure, and easy-to-understand NFT implementation that serves as a building block for digital asset creation on the Stacks ecosystem. Our vision is to democratize NFT creation by offering a straightforward contract that developers can easily deploy, customize, and integrate into their applications without the complexity of advanced features.

## Key Features

- **Mint Function**: Create new NFTs with custom metadata (name, description, image URI)
- **Transfer Function**: Securely transfer NFT ownership between accounts
- **Metadata Storage**: On-chain storage of token metadata including name, description, and image URI
- **Owner Verification**: Built-in ownership checks and authorization mechanisms
- **Read-only Functions**: Query token owners, metadata, and contract state

## Future Scope

### Short-term Enhancements
- **Batch Minting**: Allow minting multiple NFTs in a single transaction
- **Burn Functionality**: Add ability to permanently destroy NFTs
- **Royalty System**: Implement creator royalties on secondary sales
- **Approval System**: Add approve/transferFrom functionality for marketplace integration

### Medium-term Features
- **Marketplace Integration**: Built-in buying/selling functionality
- **Whitelist Minting**: Restricted minting to approved addresses
- **Reveal Mechanism**: Hidden metadata with delayed reveal functionality
- **Collection Management**: Support for multiple NFT collections within one contract

### Long-term Vision
- **Cross-chain Compatibility**: Bridge functionality to other blockchains
- **Advanced Metadata**: Support for dynamic/updatable metadata
- **Governance Integration**: Community-driven contract upgrades
- **DeFi Integration**: Use NFTs as collateral in lending protocols

## Contract Address

**Testnet**: `ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM.basic-nft-contract`

**Mainnet**: *To be deployed*

---

### Usage Instructions

1. **Deploy the contract** to your preferred Stacks network
2. **Mint NFTs** using the `mint` function (only contract owner)
3. **Transfer ownership** using the `transfer` function
4. **Query data** using the read-only functions

### Function Overview

- `mint(recipient, name, description, image-uri)` - Create new NFT
- `transfer(token-id, sender, recipient)` - Transfer NFT ownership
- `get-owner(token-id)` - Get current owner of token
- `get-token-metadata(token-id)` - Retrieve token metadata
- `get-last-token-id()` - Get total number of minted tokens
  
contract address -ST32QV9NFH3XZD869BGZ726XK5QKWYSNY95BS2Q6B.BasicNFTContract
<img width="1460" height="912" alt="image" src="https://github.com/user-attachments/assets/c76f532e-2be3-44cb-a8d2-abb7d46cf077" />

---

*Built with ❤️ on Stacks blockchain*
