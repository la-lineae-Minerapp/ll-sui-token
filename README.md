<img src="ll.png" width="96" alt="LL">

# La island (LL) on Sui

Source code of the LL coin on Sui mainnet. LL is the token of the [La Island](https://laisland.app) game.

| | |
|---|---|
| **Coin address** | `0xf42154fb8cbc8d76644833d4915155071346723e68f40064471674ebbf3cb929::ll::LL` |
| **Name / symbol** | La island / LL |
| **Decimals** | 9 |
| **First supply** | 21,000,000 LL |
| **Created** | 23 December 2026, [transaction on Suiscan](https://suiscan.xyz/mainnet/tx/7oW6k3FcJX63Sm55PLkCD7VMYvJhPRC4kzxspZQjC63x) |

Anyone can create a coin called "LL". Only the address above is La Island's LL on Sui.

## What the owner can and cannot do

- **Can** issue more LL and burn LL. The owner's wallet holds the `TreasuryCap`.
- **Can** update the coin's name, logo and description. The owner's wallet holds the `MetadataCap`.
- **Cannot** freeze anyone's LL or take it from them.
- **Cannot** change this code. The package was made immutable in the transaction that created it.

LL on Sui and LL on TON are separate supplies. There is no bridge between them.
LL on TON: `EQDUdfRozmVdHrI1kRkesSZagV5sLA6LZKRttxmXvZUxRIbr`

This contract has not been audited by an independent firm.

## Check that this code is what runs on Sui

With the [Sui CLI](https://docs.sui.io/guides/developer/getting-started/sui-install) 1.86.1:

```sh
git clone https://github.com/la-lineae-Minerapp/ll-sui-token
cd ll-sui-token
sui client switch --env mainnet
sui client verify-source .
```

It prints `Source verification succeeded!`
