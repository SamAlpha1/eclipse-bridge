# Eclipse Bridge Toolkit

Independent repository for Eclipse bridge and deposit tooling maintained under **SamAlpha1**.

## Features

- Command-line deposit tooling
- Ethereum Mainnet and Sepolia support
- Web bridge UI
- Validation and configuration helpers

## Install

```bash
yarn install
```

## CLI

The command-line entry point is located at `bin/cli.js`.

## Web UI

The React interface is available in `bridge-ui/`.

```bash
cd bridge-ui
npm install
npm start
```

## Security

Never commit private keys, RPC provider tokens, or `.env` files. The repository does not ship a private-key example file. Store the key in a local file outside the repository and pass its path to the CLI.\n\nRPC endpoints can be configured with `MAINNET_RPC_URL` and `SEPOLIA_RPC_URL`; public endpoints are used as rate-limited development fallbacks. If you previously used an RPC URL containing a provider token, revoke or rotate that token in the provider dashboard.

## License

Licensed under Apache License 2.0. See `LICENSE` for the complete license terms. Existing copyright and license notices in the source are preserved.

---

## More from SamAlpha1

Before running unfamiliar GitHub or Web3 code, scan the account and its public repositories with **[GitHub Trust Auditor](https://samalpha1.github.io/GitHubTrustAuditor/)**.

Maintained by **[SamAlpha1](https://github.com/SamAlpha1)** · Follow **[@samalpha_ on X](https://x.com/samalpha_)**
