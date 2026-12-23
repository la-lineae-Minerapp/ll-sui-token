/// La island (LL) on Sui. Initial supply 21,000,000 LL.
/// The owner keeps the TreasuryCap (mint and burn) and the MetadataCap. No freeze power exists.
module ll::ll;

use sui::coin_registry;

public struct LL has drop {}

const INITIAL_SUPPLY: u64 = 21_000_000_000_000_000; // 21,000,000 LL, 9 decimals

fun init(witness: LL, ctx: &mut TxContext) {
    let (currency, mut treasury_cap) = coin_registry::new_currency_with_otw(
        witness,
        9,
        b"LL".to_string(),
        b"La island".to_string(),
        b"La island Token gaming project".to_string(),
        b"https://wallet.laisland.app/ll.png".to_string(),
        ctx,
    );
    let supply = treasury_cap.mint(INITIAL_SUPPLY, ctx);
    let metadata_cap = currency.finalize(ctx);
    transfer::public_transfer(treasury_cap, ctx.sender());
    transfer::public_transfer(metadata_cap, ctx.sender());
    transfer::public_transfer(supply, ctx.sender());
}
