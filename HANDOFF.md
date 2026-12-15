---
cursor:
  subagentId: "bc-8ffd3414-58e8-5dd9-804c-3c67606556ec"
---

# Handoff

Prepared for milanicode on the fork https://github.com/milanicode/bytex, based on upstream https://github.com/BYTEX-TRADE/bytex commit `a0e400c3438e29dd0839bca6b081491c097606b2`. Nothing in this file was posted to BYTEX-TRADE/bytex, and no pull request was opened.

Author of the sandbox commits: milanicode <266385706+milanicode@users.noreply.github.com>. Commit message on every sandbox branch, unchanged: `feat(configs): add Kraken BTC/USD spot sandbox configuration`.

Console lines from `bytex` are stamped in UTC. The times below that name a zone are America/Sao_Paulo (UTC-3).

## Push

Git on this machine cannot authenticate to GitHub. `git push https://github.com/milanicode/bytex.git` fails with `could not read Username for 'https://github.com'` (`gh` is not logged in, there is no SSH key, and the only secret name in the environment is `FRED_API_KEY`). Public read of the fork works. The branches below are local until a write credential is available. Intended URLs, once pushed:

- https://github.com/milanicode/bytex/tree/sandbox-kraken
- https://github.com/milanicode/bytex/tree/sandbox-gate
- https://github.com/milanicode/bytex/tree/sandbox-okx
- https://github.com/milanicode/bytex/tree/sandbox-hyperliquid
- https://github.com/milanicode/bytex/tree/sandbox-bitget
- https://github.com/milanicode/bytex/blob/handoff/HANDOFF.md
- https://github.com/milanicode/bytex/tree/community-strategy

## Sandbox branches

Each branch is one commit on `a0e400c`. The diff is the config JSON plus one added line in `docs/integrations/<venue>.md`. No extra markdown, no log, no test file, no `fallbacks/`, no dll. `plugins/Bytex.Examples.dll` is untracked and was not committed.

The `dotnet build` and `dotnet test tests/Bytex.Cli.Tests` results below were recorded on the earlier two-line doc commits. Those commits were then amended so the doc change is one physical line. The filename is still in that line. The one-line commits were not built or tested again, because the suite was stopped.

| Branch | Commit | Build | `dotnet test tests/Bytex.Cli.Tests` |
| --- | --- | --- | --- |
| `sandbox-kraken` | `989d8083f1b9a310158863db296dc3bfdac17a0a` | succeeded, 0 warnings, 0 errors, 43.30s | Passed. Failed 0, Passed 262, Skipped 0, Total 262. Duration 10 m 4 s |
| `sandbox-gate` | `72a418db1bc9a5c851a5104d631e600c34ca3fdb` | succeeded, 0 warnings, 0 errors, 35.22s | Passed. Failed 0, Passed 262, Skipped 0, Total 262. Duration 10 m 3 s |
| `sandbox-okx` | `5c869890a953b41cd13bc00a3555aa119742b7fd` | succeeded, 0 warnings, 0 errors, 37.79s | Passed. Failed 0, Passed 262, Skipped 0, Total 262. Duration 10 m 4 s |
| `sandbox-hyperliquid` | `e1b90b42b94a6343b7b2d2e5522a79405fddf81a` | succeeded, 0 warnings, 0 errors, 37.10s | not run (killed after the test host started, before a Passed/Failed line) |
| `sandbox-bitget` | `24052d9de8e7b733b22f21dc4ef294fcfb58dca4` | not run | not run |

Gate `productType` in the committed JSON is the lowercase string `spot`. That spelling booted: the process connected to `wss://api.gateio.ws/ws/v4/` and registered `GATE-SANDBOX`.

## Paste-ready run logs

### Kraken (`sandbox-kraken`)

Market `bx-market:v2/KRAKEN/BTC-USD`. `productType` `spot`. Balances `100000 USD` and `1 BTC`. Execution factory `SANDBOX` only. No keys. Ran 2026-12-15 about 13:41 America/Sao_Paulo. Exit 0.

```
16:41:29.647 info: Bytex.Core.Engines.OrderCoordinator[0] Registered execution client KRAKEN-SANDBOX for KRAKEN
16:41:29.722 info: Bytex.Live.TradingNode[0] Starting trading node SANDBOX-001 (Sandbox)
16:41:30.139 info: Bytex.Adapters.Kraken.KrakenDataClient[0] WebSocket connected to wss://ws.kraken.com/v2
16:41:30.158 info: Bytex.Live.Sandbox.SandboxExecutionClient[0] Asked KRAKEN for the book of bx-market:v2/KRAKEN/BTC-USD: this node's paper venue matches against it
16:41:30.201 info: Bytex.Live.TradingNode[0] Display prices: quotes subscribed for bx-market:v2/KRAKEN/BTC-USD
price 44844.55 quote bid 44844.5 ask 44844.6 at 2026-12-15 13:41:35.476 America/Sao_Paulo (event ts 1797352895476500000)
environment Sandbox, execution client KRAKEN-SANDBOX
```

### Gate (`sandbox-gate`)

Re-run with lowercase `productType` `spot`. Market `bx-market:v2/GATE/BTC_USDT`. Balances `100000 USDT` and `1 BTC`. No keys. Started 2026-12-15 16:51:46 America/Sao_Paulo. Boot succeeded.

```
19:52:08.755 info: Bytex.Core.Engines.OrderCoordinator[0] Registered execution client GATE-SANDBOX for GATE
19:52:08.851 info: Bytex.Live.TradingNode[0] Starting trading node SANDBOX-001 (Sandbox)
19:52:10.224 info: Bytex.Adapters.Gate.GateDataClient[0] WebSocket connected to wss://api.gateio.ws/ws/v4/
19:52:10.247 info: Bytex.Live.Sandbox.SandboxExecutionClient[0] Asked GATE for the book of bx-market:v2/GATE/BTC_USDT: this node's paper venue matches against it
19:52:10.279 info: Bytex.Core.Engines.OrderCoordinator[0] Execution client GATE-SANDBOX connected
price 45522.75 quote bid 45522.7 ask 45522.8 at 2026-12-15 16:52:14.356 America/Sao_Paulo (event ts 1797364334356000000)
environment Sandbox, execution client GATE-SANDBOX
```

### OKX (`sandbox-okx`)

`instrumentType` `spot`. There is no `productType`. Market `bx-market:v2/OKX/BTC-USDT`. Balances `100000 USDT` and `1 BTC`. No keys. Ran 2026-12-15 about 13:40 America/Sao_Paulo. Exit 0.

```
16:40:41.516 info: Bytex.Core.Engines.OrderCoordinator[0] Registered execution client OKX-SANDBOX for OKX
16:40:41.589 info: Bytex.Live.TradingNode[0] Starting trading node SANDBOX-001 (Sandbox)
16:40:42.443 info: Bytex.Adapters.Okx.OkxDataClient[0] WebSocket connected to wss://ws.okx.com:8443/ws/v5/public
16:40:43.058 info: Bytex.Adapters.Okx.OkxDataClient[0] WebSocket connected to wss://ws.okx.com:8443/ws/v5/business
16:40:43.073 info: Bytex.Live.Sandbox.SandboxExecutionClient[0] Asked OKX for the book of bx-market:v2/OKX/BTC-USDT: this node's paper venue matches against it
16:40:43.116 info: Bytex.Live.TradingNode[0] Display prices: quotes subscribed for bx-market:v2/OKX/BTC-USDT
price 44910.5 trade at 2026-12-15 13:40:45.099 America/Sao_Paulo (event ts 1797352845099000000)
environment Sandbox, execution client OKX-SANDBOX
```

### Hyperliquid (`sandbox-hyperliquid`)

No `productType`. Market `bx-market:v2/HYPERLIQUID/BTC-PERP`. Account type `margin`. Balance `100000 USDC` only. No `privateKey`, no `accountAddress`. Ran 2026-12-15 about 13:39 America/Sao_Paulo. Exit 0.

```
16:39:43.205 info: Bytex.Core.Engines.OrderCoordinator[0] Registered execution client HYPERLIQUID-SANDBOX for HYPERLIQUID
16:39:43.279 info: Bytex.Live.TradingNode[0] Starting trading node SANDBOX-001 (Sandbox)
16:39:43.916 info: Bytex.Adapters.Hyperliquid.HyperliquidDataClient[0] WebSocket connected to wss://api.hyperliquid.xyz/ws
16:39:43.928 info: Bytex.Live.Sandbox.SandboxExecutionClient[0] Asked HYPERLIQUID for the book of bx-market:v2/HYPERLIQUID/BTC-PERP: this node's paper venue matches against it
16:39:43.941 info: Bytex.Core.Portfolios.Portfolio[0] Initialized account MarginAccount(id=HYPERLIQUID-SANDBOX, type=Margin, base=None, balances=[100000.00000000 USDC])
16:39:43.971 info: Bytex.Live.TradingNode[0] Display prices: quotes subscribed for bx-market:v2/HYPERLIQUID/BTC-PERP
price 44891.5 quote bid 44891.0 ask 44892.0 at 2026-12-15 13:39:47.898 America/Sao_Paulo (event ts 1797352787898000000)
environment Sandbox, execution client HYPERLIQUID-SANDBOX
```

### Bitget (`sandbox-bitget`)

`productType` `spot`. Market `bx-market:v2/BITGET/BTCUSDT`. Balances `100000 USDT` and `1 BTC`. No keys. Ran 2026-12-15 about 13:38 America/Sao_Paulo. Exit 0.

```
16:38:57.465 info: Bytex.Core.Engines.OrderCoordinator[0] Registered execution client BITGET-SANDBOX for BITGET
16:38:57.541 info: Bytex.Live.TradingNode[0] Starting trading node SANDBOX-001 (Sandbox)
16:38:58.406 info: Bytex.Adapters.Bitget.BitgetDataClient[0] WebSocket connected to wss://ws.bitget.com/v2/ws/public
16:38:58.421 info: Bytex.Live.Sandbox.SandboxExecutionClient[0] Asked BITGET for the book of bx-market:v2/BITGET/BTCUSDT: this node's paper venue matches against it
16:38:58.476 info: Bytex.Live.TradingNode[0] Display prices: quotes subscribed for bx-market:v2/BITGET/BTCUSDT
price 44902.095 quote bid 44902.09 ask 44902.10 at 2026-12-15 13:39:02.316 America/Sao_Paulo (event ts 1797352742316000000)
environment Sandbox, execution client BITGET-SANDBOX
```

## Commands

Build the examples plugin and copy it where the CLI loads plugins. From the repository root, with the .NET 10 SDK (`global.json` asks for 10.0.100, roll forward to the latest feature band; this machine used 10.0.405):

```sh
export DOTNET_ROOT="$HOME/.dotnet"
export PATH="$DOTNET_ROOT:$PATH"
export DOTNET_CLI_TELEMETRY_OPTOUT=1
dotnet build examples/Bytex.Examples/Bytex.Examples.csproj
mkdir -p plugins
cp examples/Bytex.Examples/bin/Debug/net10.0/Bytex.Examples.dll plugins/Bytex.Examples.dll
```

Run one config. Repeat with the other filenames. `--display-prices` and `--control` are what print a timestamped quote; the starter issue's command is the same line without those two flags.

```sh
dotnet run --project src/Bytex.Cli -- --plugins ./plugins run --config examples/configs/sandbox-kraken-ema-cross.json --display-prices --control kraken-sandbox --duration 00:03:00
dotnet run --project src/Bytex.Cli -- --plugins ./plugins run --config examples/configs/sandbox-gate-ema-cross.json --display-prices --control gate-sandbox --duration 00:01:15
dotnet run --project src/Bytex.Cli -- --plugins ./plugins run --config examples/configs/sandbox-okx-ema-cross.json --display-prices --control okx-sandbox --duration 00:01:15
dotnet run --project src/Bytex.Cli -- --plugins ./plugins run --config examples/configs/sandbox-hyperliquid-ema-cross.json --display-prices --control hyperliquid-sandbox --duration 00:01:15
dotnet run --project src/Bytex.Cli -- --plugins ./plugins run --config examples/configs/sandbox-bitget-ema-cross.json --display-prices --control bitget-sandbox --duration 00:01:15
```

Build and the CLI test project, per branch (do not start these five together; each `dotnet test tests/Bytex.Cli.Tests` took about 10 minutes):

```sh
dotnet build
dotnet test tests/Bytex.Cli.Tests
```

## Failed or unverified

- GitHub push: failed, no credentials. Branches are local only.
- Hyperliquid `dotnet test`: killed. Build had already succeeded. No pass/fail count.
- Bitget `dotnet build` and `dotnet test`: not run.
- The one-line doc amend on all five branches: not rebuilt and not retested. The recorded passes are from the two-line commits those amends replaced (`c944fd6`, `562d8f6`, `88e6cc8`, and the Hyperliquid build on `22143a2`).
- A fill is not in any log. The runs show the public book and Sandbox execution only.
- Official GitHub issues whose body is the starter text in `.github/hackathon/issues/` were not found (search for "Comment here to claim it" and "One person may claim one issue" returned nothing on 2026-12-15). Claim text is not posted.

## Claim comments

These are paste-ready comments for the official good-first-issue once a maintainer posts it. They were not submitted. Do not paste them onto someone else's claim issue. Searches on 2026-12-15 found no issue with the starter title. Unofficial claim issues that are not the starter, and that this text was not posted to: Kraken #416, Gate #424, OKX #445, Bitget #588, Hyperliquid #766 (closed).

### Kraken

```
Claiming the Kraken sandbox good-first-issue (.github/hackathon/issues/sandbox-kraken.md).

Branch sandbox-kraken on https://github.com/milanicode/bytex adds examples/configs/sandbox-kraken-ema-cross.json and one line in docs/integrations/kraken.md. productType is spot. Market bx-market:v2/KRAKEN/BTC-USD. SANDBOX execution only, balances 100000 USD and 1 BTC, no API keys. A live run connected to wss://ws.kraken.com/v2 and printed quote 44844.55 at 2026-12-15 13:41:35.476 America/Sao_Paulo. Please assign this issue to milanicode if it is still open.
```

### Gate

```
Claiming the Gate sandbox good-first-issue (.github/hackathon/issues/sandbox-gate.md).

Branch sandbox-gate on https://github.com/milanicode/bytex adds examples/configs/sandbox-gate-ema-cross.json and one line in docs/integrations/gate.md. productType is the lowercase string spot. Market bx-market:v2/GATE/BTC_USDT. SANDBOX execution only, balances 100000 USDT and 1 BTC, no API keys. A live run connected to wss://api.gateio.ws/ws/v4/ and printed quote 45522.75 at 2026-12-15 16:52:14.356 America/Sao_Paulo. Please assign this issue to milanicode if it is still open.
```

### OKX

```
Claiming the OKX sandbox good-first-issue (.github/hackathon/issues/sandbox-okx.md).

Branch sandbox-okx on https://github.com/milanicode/bytex adds examples/configs/sandbox-okx-ema-cross.json and one line in docs/integrations/okx.md. The selector is instrumentType spot, not productType. Market bx-market:v2/OKX/BTC-USDT. SANDBOX execution only, balances 100000 USDT and 1 BTC, no API keys. A live run connected to the OKX public and business sockets and printed trade 44910.5 at 2026-12-15 13:40:45.099 America/Sao_Paulo. Please assign this issue to milanicode if it is still open.
```

### Hyperliquid

```
Claiming the Hyperliquid sandbox good-first-issue (.github/hackathon/issues/sandbox-hyperliquid.md).

Branch sandbox-hyperliquid on https://github.com/milanicode/bytex adds examples/configs/sandbox-hyperliquid-ema-cross.json and one line in docs/integrations/hyperliquid.md. Market bx-market:v2/HYPERLIQUID/BTC-PERP. SANDBOX margin account with 100000 USDC only, no private key and no account address. A live run connected to wss://api.hyperliquid.xyz/ws and printed quote 44891.5 at 2026-12-15 13:39:47.898 America/Sao_Paulo. Please assign this issue to milanicode if it is still open.
```

### Bitget

```
Claiming the Bitget sandbox good-first-issue (.github/hackathon/issues/sandbox-bitget.md).

Branch sandbox-bitget on https://github.com/milanicode/bytex adds examples/configs/sandbox-bitget-ema-cross.json and one line in docs/integrations/bitget.md. productType is spot. Market bx-market:v2/BITGET/BTCUSDT. SANDBOX execution only, balances 100000 USDT and 1 BTC, no API keys. A live run connected to wss://ws.bitget.com/v2/ws/public and printed quote 44902.095 at 2026-12-15 13:39:02.316 America/Sao_Paulo. Please assign this issue to milanicode if it is still open.
```

## Pull request descriptions

Not opened. Each description follows `.github/pull_request_template.md`. `Closes #<ISSUE>` is a placeholder because the official issue number was not found. The run log in each description is the paste block from the section above.

### Kraken

```
## What and why

Adds the Kraken paper node `examples/configs/sandbox-kraken-ema-cross.json` and one line in `docs/integrations/kraken.md` that names it. The EMA cross example runs on public Kraken BTC/USD spot data with local simulated execution. `productType` is `spot`, the market is `bx-market:v2/KRAKEN/BTC-USD`, and the only execution factory is `SANDBOX` with `100000 USD` and `1 BTC`. No exchange credentials.

Closes #<ISSUE>

## Tests

The change is a configuration plus a documentation line, so there is no new test class. The shipped CLI suite was run on the parent commit of this branch before the documentation line was wrapped onto one line. That run passed. The one-line commit itself was not retested.

- [ ] New behaviour is covered by tests, or a bug fix comes with a test that fails without it
- [x] `dotnet build` is clean and `dotnet test` passes locally
- [ ] Not applicable (documentation, comments, build scripts only), because:

`dotnet build`: succeeded, 0 warnings, 0 errors. `dotnet test tests/Bytex.Cli.Tests`: Failed 0, Passed 262, Skipped 0, Total 262.

Live run (console stamps are UTC):

```
16:41:29.647 info: Bytex.Core.Engines.OrderCoordinator[0] Registered execution client KRAKEN-SANDBOX for KRAKEN
16:41:29.722 info: Bytex.Live.TradingNode[0] Starting trading node SANDBOX-001 (Sandbox)
16:41:30.139 info: Bytex.Adapters.Kraken.KrakenDataClient[0] WebSocket connected to wss://ws.kraken.com/v2
16:41:30.158 info: Bytex.Live.Sandbox.SandboxExecutionClient[0] Asked KRAKEN for the book of bx-market:v2/KRAKEN/BTC-USD: this node's paper venue matches against it
price 44844.55 quote bid 44844.5 ask 44844.6 at 2026-12-15 13:41:35.476 America/Sao_Paulo
```

## Checklist

- [x] Deterministic event ordering is preserved (tradingRuntime, engines, clock, matching)
- [x] No `double`/`float` arithmetic on prices, quantities or balances
- [ ] Public contract or architectural change has a note under `docs/design/`
- [ ] New dependencies are in `Directory.Packages.props` and `THIRD-PARTY-NOTICES.md`
```

The nested fences above are the description a reviewer would see, except the inner log fence must be indented or replaced with a four-backtick fence when pasting into GitHub. The log lines are the same as the Kraken paste block.

### Gate

```
## What and why

Adds the Gate paper node `examples/configs/sandbox-gate-ema-cross.json` and one line in `docs/integrations/gate.md` that names it. `productType` is the lowercase string `spot`. The market is `bx-market:v2/GATE/BTC_USDT`. The only execution factory is `SANDBOX` with `100000 USDT` and `1 BTC`. No exchange credentials.

Closes #<ISSUE>

## Tests

No new test class. `dotnet build` succeeded and `dotnet test tests/Bytex.Cli.Tests` passed on the parent commit (Failed 0, Passed 262, Skipped 0, Total 262). The one-line documentation amend was not retested.

- [ ] New behaviour is covered by tests, or a bug fix comes with a test that fails without it
- [x] `dotnet build` is clean and `dotnet test` passes locally
- [ ] Not applicable (documentation, comments, build scripts only), because:

Live run, lowercase `spot` (console stamps are UTC):

```
19:52:08.755 info: Bytex.Core.Engines.OrderCoordinator[0] Registered execution client GATE-SANDBOX for GATE
19:52:08.851 info: Bytex.Live.TradingNode[0] Starting trading node SANDBOX-001 (Sandbox)
19:52:10.224 info: Bytex.Adapters.Gate.GateDataClient[0] WebSocket connected to wss://api.gateio.ws/ws/v4/
19:52:10.247 info: Bytex.Live.Sandbox.SandboxExecutionClient[0] Asked GATE for the book of bx-market:v2/GATE/BTC_USDT: this node's paper venue matches against it
19:52:10.279 info: Bytex.Core.Engines.OrderCoordinator[0] Execution client GATE-SANDBOX connected
price 45522.75 quote bid 45522.7 ask 45522.8 at 2026-12-15 16:52:14.356 America/Sao_Paulo
```

## Checklist

- [x] Deterministic event ordering is preserved (tradingRuntime, engines, clock, matching)
- [x] No `double`/`float` arithmetic on prices, quantities or balances
- [ ] Public contract or architectural change has a note under `docs/design/`
- [ ] New dependencies are in `Directory.Packages.props` and `THIRD-PARTY-NOTICES.md`
```

### OKX

```
## What and why

Adds the OKX paper node `examples/configs/sandbox-okx-ema-cross.json` and one line in `docs/integrations/okx.md` that names it. The family selector is `instrumentType` `spot`, not `productType`. The market is `bx-market:v2/OKX/BTC-USDT`. The only execution factory is `SANDBOX` with `100000 USDT` and `1 BTC`. No exchange credentials.

Closes #<ISSUE>

## Tests

No new test class. `dotnet build` succeeded and `dotnet test tests/Bytex.Cli.Tests` passed on the parent commit (Failed 0, Passed 262, Skipped 0, Total 262). The one-line documentation amend was not retested.

- [ ] New behaviour is covered by tests, or a bug fix comes with a test that fails without it
- [x] `dotnet build` is clean and `dotnet test` passes locally
- [ ] Not applicable (documentation, comments, build scripts only), because:

Live run (console stamps are UTC):

```
16:40:41.516 info: Bytex.Core.Engines.OrderCoordinator[0] Registered execution client OKX-SANDBOX for OKX
16:40:41.589 info: Bytex.Live.TradingNode[0] Starting trading node SANDBOX-001 (Sandbox)
16:40:42.443 info: Bytex.Adapters.Okx.OkxDataClient[0] WebSocket connected to wss://ws.okx.com:8443/ws/v5/public
16:40:43.058 info: Bytex.Adapters.Okx.OkxDataClient[0] WebSocket connected to wss://ws.okx.com:8443/ws/v5/business
16:40:43.073 info: Bytex.Live.Sandbox.SandboxExecutionClient[0] Asked OKX for the book of bx-market:v2/OKX/BTC-USDT: this node's paper venue matches against it
price 44910.5 trade at 2026-12-15 13:40:45.099 America/Sao_Paulo
```

## Checklist

- [x] Deterministic event ordering is preserved (tradingRuntime, engines, clock, matching)
- [x] No `double`/`float` arithmetic on prices, quantities or balances
- [ ] Public contract or architectural change has a note under `docs/design/`
- [ ] New dependencies are in `Directory.Packages.props` and `THIRD-PARTY-NOTICES.md`
```

### Hyperliquid

```
## What and why

Adds the Hyperliquid paper node `examples/configs/sandbox-hyperliquid-ema-cross.json` and one line in `docs/integrations/hyperliquid.md` that names it. The market is `bx-market:v2/HYPERLIQUID/BTC-PERP`. The simulated account is margin with `100000 USDC` only. There is no private key and no account address.

Closes #<ISSUE>

## Tests

No new test class. `dotnet build` succeeded (0 warnings, 0 errors). `dotnet test tests/Bytex.Cli.Tests` was killed after the test host started and has no pass/fail count.

- [ ] New behaviour is covered by tests, or a bug fix comes with a test that fails without it
- [ ] `dotnet build` is clean and `dotnet test` passes locally
- [ ] Not applicable (documentation, comments, build scripts only), because:

Live run (console stamps are UTC):

```
16:39:43.205 info: Bytex.Core.Engines.OrderCoordinator[0] Registered execution client HYPERLIQUID-SANDBOX for HYPERLIQUID
16:39:43.279 info: Bytex.Live.TradingNode[0] Starting trading node SANDBOX-001 (Sandbox)
16:39:43.916 info: Bytex.Adapters.Hyperliquid.HyperliquidDataClient[0] WebSocket connected to wss://api.hyperliquid.xyz/ws
16:39:43.928 info: Bytex.Live.Sandbox.SandboxExecutionClient[0] Asked HYPERLIQUID for the book of bx-market:v2/HYPERLIQUID/BTC-PERP: this node's paper venue matches against it
16:39:43.941 info: Bytex.Core.Portfolios.Portfolio[0] Initialized account MarginAccount(id=HYPERLIQUID-SANDBOX, type=Margin, base=None, balances=[100000.00000000 USDC])
price 44891.5 quote bid 44891.0 ask 44892.0 at 2026-12-15 13:39:47.898 America/Sao_Paulo
```

## Checklist

- [x] Deterministic event ordering is preserved (tradingRuntime, engines, clock, matching)
- [x] No `double`/`float` arithmetic on prices, quantities or balances
- [ ] Public contract or architectural change has a note under `docs/design/`
- [ ] New dependencies are in `Directory.Packages.props` and `THIRD-PARTY-NOTICES.md`
```

### Bitget

```
## What and why

Adds the Bitget paper node `examples/configs/sandbox-bitget-ema-cross.json` and one line in `docs/integrations/bitget.md` that names it. `productType` is `spot`. The market is `bx-market:v2/BITGET/BTCUSDT`. The only execution factory is `SANDBOX` with `100000 USDT` and `1 BTC`. No exchange credentials.

Closes #<ISSUE>

## Tests

No new test class. `dotnet build` and `dotnet test tests/Bytex.Cli.Tests` were not run on this branch. The suite was stopped before this branch was checked out.

- [ ] New behaviour is covered by tests, or a bug fix comes with a test that fails without it
- [ ] `dotnet build` is clean and `dotnet test` passes locally
- [ ] Not applicable (documentation, comments, build scripts only), because:

Live run (console stamps are UTC):

```
16:38:57.465 info: Bytex.Core.Engines.OrderCoordinator[0] Registered execution client BITGET-SANDBOX for BITGET
16:38:57.541 info: Bytex.Live.TradingNode[0] Starting trading node SANDBOX-001 (Sandbox)
16:38:58.406 info: Bytex.Adapters.Bitget.BitgetDataClient[0] WebSocket connected to wss://ws.bitget.com/v2/ws/public
16:38:58.421 info: Bytex.Live.Sandbox.SandboxExecutionClient[0] Asked BITGET for the book of bx-market:v2/BITGET/BTCUSDT: this node's paper venue matches against it
price 44902.095 quote bid 44902.09 ask 44902.10 at 2026-12-15 13:39:02.316 America/Sao_Paulo
```

## Checklist

- [x] Deterministic event ordering is preserved (tradingRuntime, engines, clock, matching)
- [x] No `double`/`float` arithmetic on prices, quantities or balances
- [ ] Public contract or architectural change has a note under `docs/design/`
- [ ] New dependencies are in `Directory.Packages.props` and `THIRD-PARTY-NOTICES.md`
```

## Local branch SHAs

These are the branch tips on this machine. Nothing below is on the fork.

- sandbox-kraken 989d808
- sandbox-gate 72a418d
- sandbox-okx 5c86989
- sandbox-hyperliquid e1b90b4
- sandbox-bitget 24052d9
- handoff 772f3b0
- community-strategy 5f9354e

Full hashes: sandbox-kraken `989d8083f1b9a310158863db296dc3bfdac17a0a`, sandbox-gate `72a418db1bc9a5c851a5104d631e600c34ca3fdb`, sandbox-okx `5c869890a953b41cd13bc00a3555aa119742b7fd`, sandbox-hyperliquid `e1b90b42b94a6343b7b2d2e5522a79405fddf81a`, sandbox-bitget `24052d9de8e7b733b22f21dc4ef294fcfb58dca4`, handoff `772f3b09a518f3c458e2d540187e124571543554`, community-strategy `5f9354e75f4831ea919f19f57b306a60d3aeb4da`.

## GitHub push

git push failed with "could not read Username for https://github.com". Nothing is on the fork. No pull request was opened, no comment was posted, and DoraHacks was not submitted.

## Community strategy

Branch `community-strategy`, commit `5f9354e`, parent `a0e400c`. Directory `examples/community/milanicode-close-location-hold/`. Copies of those files are in this store folder under `milanicode-close-location-hold/`.

The idea is not an EMA cross. It buys when the close has stayed in the top quarter of the bar for 3 bars and the bar's range is still under 1.5 times ATR(14). Open community pull requests checked on 2026-12-15 covered VWAP bands, Keltner, Donchian, Supertrend, RSI pullback, z-score, opening range, pin bars, Aroon, and Ichimoku, among the first 50 of 96 open strategy pull requests. This one is not those.

Done:

- `strategy.json` validated with `documents validate`: "Close-location hold: valid (0 warnings)". Instrument and data checks were skipped because that command was run without `--catalog`.
- Sample catalog written with `dotnet run --project examples/Bytex.Examples -- write-sample-catalog ./catalog 5000` (seed 7, start price 50000, 5000 one-minute bars of `bx-market:v2/SIM/BTCUSDT`). The catalog is not in the commit and not in this store copy.
- Backtest exit 0. `result.json` is in the commit and in this store copy. The README records the figures.
- `ShippedExampleTests` skips `examples/community/**/result.json`, because that file is an engine report and the test otherwise tries to read every examples JSON as a strategy document. That skip was not executed as a test.

Result, USDT unless noted. Period 2025-01-01 00:01:00Z through 2025-01-04 11:20:00Z. 5000 bars, 0.444 seconds.

- Orders 68. Positions 17 closed, 0 open.
- Win rate 23.5 percent. Winners 4, losers 13. Average duration 20 minutes, which matches the 20-bar time stop.
- Start 1,000,000.00 USDT, end 999,927.49 USDT, PnL -72.51 USDT (-0.01 percent), fees 90.54 USDT.
- Max drawdown 75.47 USDT (0.01 percent). Sharpe -21.30. Sortino -13.34. Profit factor 0.31. Expectancy -4.27 USDT.
- BTC balance unchanged at 10.00.

Commands, from the repository root:

```sh
dotnet run --project examples/Bytex.Examples -- write-sample-catalog ./catalog 5000
dotnet run --project src/Bytex.Cli -- documents validate --document examples/community/milanicode-close-location-hold/strategy.json
dotnet run --project src/Bytex.Cli -- backtest --config examples/community/milanicode-close-location-hold/backtest.json --output ./reports
```

Left on that branch: the backtest was run once and not repeated; `documents validate` was not repeated with `--catalog`; the `ShippedExampleTests` skip was not run.

## Indicator issues

Open pull requests on BYTEX-TRADE/bytex as of 2026-12-15, from GitHub search. Stochastic RSI has the fewest, at 2. It was not started. There is no `indicator-stochrsi` branch.

| Indicator | Open PRs |
| --- | ---: |
| Stochastic RSI | 2 |
| Williams %R | 3 |
| TEMA | 3 |
| Chaikin Money Flow | 3 |
| Vortex | 3 |
| Choppiness | 3 |
| TRIX | 4 |
| KAMA | 4 |
