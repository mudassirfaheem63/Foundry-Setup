# 08 — Foundry Development, Testing, and Deployment

## Assignment kya hai?

Forge se ek contract build karo, ek successful call aur ek revert hone wali
call test karo, Anvil par locally deploy karke Cast se state parho, phir wohi
deployment script testnet (Sepolia) par chalao.

## Kahani simple si hai

Samjho Foundry tumhari workshop hai. `forge build` matlab machine tayyar
karna, `forge test` matlab machine ko workshop mein hi chala kar check karna
ke sahi chalti hai aur ghalat istemal par rukti bhi hai ya nahi, Anvil tumhari
apni local gali hai jahan pehle practice hoti hai, aur Sepolia asal sheher
(testnet) hai jahan aakhir mein deploy hota hai. Cast tumhara meter hai jis se
state parhte ho.

## Folder mein kya hai?

```
08-foundry-development/
├── foundry.toml
├── src/
│   └── SimpleCounter.sol        # owner, number, increment, decrement, setNumber
├── script/
│   └── DeploySimpleCounter.s.sol
└── test/
    └── SimpleCounter.t.sol      # success tests + revert tests
```

Contract ka kaam:

- `increment()` — number 1 barhata hai, koi bhi kar sakta hai
- `decrement()` — number 1 ghatata hai, **zero par revert** (`CannotGoBelowZero`)
- `setNumber(n)` — sirf owner kar sakta hai, dusra kare to **revert** (`NotOwner`)

Koi external dependency nahi hai (forge-std bhi nahi), is liye `forge install`
chalane ki zaroorat nahi.

## Step 1 — Build aur test

Is folder ke andar Git Bash mein:

```bash
forge build
forge test -vv
```

Expected: **5 tests pass** — increment success, decrement success, zero par
decrement revert, non-owner ka setNumber revert, owner ka setNumber success.

## Step 2 — Anvil par local deploy

Pehle terminal mein Anvil chalao (ye chalta rahega, band mat karna):

```bash
anvil
```

Dusre terminal mein, is folder se deploy karo. Ye Anvil ke account-0 ki mashhoor
test key hai (sirf local practice ke liye, asal paisay wali key kabhi aisi
jagah mat likhna):

```bash
forge script script/DeploySimpleCounter.s.sol --rpc-url http://127.0.0.1:8545 --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 --broadcast
```

Output mein `Return` ke neeche counter ka address aayega. Fresh Anvil par pehla
deploy hamesha ye hota hai: `0x5FbDB2315678afecb367f032d93F642f64180aa3`.

## Step 3 — Cast se state parho aur badlo

```bash
cast call 0x5FbDB2315678afecb367f032d93F642f64180aa3 "number()(uint256)" --rpc-url http://127.0.0.1:8545
```

Expected: `0`. Ab increment bhejo aur dobara parho:

```bash
cast send 0x5FbDB2315678afecb367f032d93F642f64180aa3 "increment()" --rpc-url http://127.0.0.1:8545 --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80
cast call 0x5FbDB2315678afecb367f032d93F642f64180aa3 "number()(uint256)" --rpc-url http://127.0.0.1:8545
```

Expected: ab `1` aayega. Revert bhi Anvil par dekhna ho to number ko zero par
la kar `decrement()` bhejo, transaction revert hogi.

## Step 4 — Sepolia testnet par deploy

Root `Solidity-Projects` folder ki `.env` istemal hogi (usi mein
`PRIVATE_KEY` aur `SEPOLIA_RPC_URL` hain). Is folder se:

```bash
source ../.env
forge script script/DeploySimpleCounter.s.sol --rpc-url "$SEPOLIA_RPC_URL" --private-key "$PRIVATE_KEY" --broadcast
```

Output mein contract address aur transaction hash aayega. Phir Cast se check:

```bash
cast call <DEPLOYED_ADDRESS> "number()(uint256)" --rpc-url "$SEPOLIA_RPC_URL"
cast send <DEPLOYED_ADDRESS> "increment()" --rpc-url "$SEPOLIA_RPC_URL" --private-key "$PRIVATE_KEY"
cast call <DEPLOYED_ADDRESS> "number()(uint256)" --rpc-url "$SEPOLIA_RPC_URL"
```

Expected: pehle `0`, increment ke baad `1`. Hash aur address mujhe bhej dena,
record kar dunga.

## Checklist

- [x] `forge build` kamyab
- [x] Successful call ka test (increment/decrement/setNumber)
- [x] Revert call ka test (zero par decrement, non-owner setNumber)
- [x] Anvil par deploy + Cast se state parhna
- [ ] Sepolia par deploy script chalana (tumhara step, upar commands hain)
