#!/usr/bin/env bash
set -euo pipefail

CONFIG_FILE="$HOME/.eclipse_deposit_settings"

wallet_address=""
key_file=""
destination_address=""
amount=""
network="sepolia"
rpc_url=""
num_transactions="1"

# Settings are plain data, never sourced or evaluated as shell code.
if [[ -f "$CONFIG_FILE" ]]; then
  while IFS='=' read -r name value || [[ -n "${name:-}" ]]; do
    case "$name" in
      wallet_address) wallet_address="$value" ;;
      key_file) key_file="$value" ;;
      destination_address) destination_address="$value" ;;
      amount) amount="$value" ;;
      network) network="$value" ;;
      rpc_url) rpc_url="$value" ;;
      num_transactions) num_transactions="$value" ;;
    esac
  done < "$CONFIG_FILE"
fi

while true; do
  printf '\nEclipse Deposit Runner\n'
  printf '1) Wallet address: %s\n' "${wallet_address:-not set}"
  printf '2) Private key file: %s\n' "${key_file:-not set}"
  printf '3) Solana destination: %s\n' "${destination_address:-not set}"
  printf '4) Amount (ETH): %s\n' "${amount:-not set}"
  printf '5) Network: %s\n' "$network"
  printf '6) RPC URL: %s\n' "${rpc_url:-default}"
  printf '7) Transaction count: %s\n' "$num_transactions"
  printf '8) Continue\n9) Exit\n'
  read -r -p "Choose an option: " choice
  case "$choice" in
    1) read -r -p "Wallet address: " wallet_address ;;
    2) read -r -p "Private key file path: " key_file ;;
    3) read -r -p "Solana destination address: " destination_address ;;
    4) read -r -p "Amount in ETH: " amount ;;
    5)
      read -r -p "Network (mainnet/sepolia): " network
      if [[ "$network" != "mainnet" && "$network" != "sepolia" ]]; then
        echo "Invalid network." >&2
        network="sepolia"
      fi
      ;;
    6) read -r -p "JSON-RPC URL (blank for default): " rpc_url ;;
    7) read -r -p "Number of transactions: " num_transactions ;;
    8) break ;;
    9) exit 0 ;;
    *) echo "Invalid option." >&2 ;;
  esac
done

if [[ -z "$wallet_address" || -z "$key_file" || -z "$destination_address" || -z "$amount" ]]; then
  echo "Wallet, key file, destination and amount are required." >&2
  exit 1
fi
if [[ ! -f "$key_file" ]]; then
  echo "Private key file does not exist: $key_file" >&2
  exit 1
fi
if [[ ! "$amount" =~ ^[0-9]+([.][0-9]+)?$ || ! "$amount" =~ [1-9] ]]; then
  echo "Amount must be a positive decimal ETH value." >&2
  exit 1
fi
if [[ ! "$num_transactions" =~ ^[1-9]([0-9])?$ ]]; then
  echo "Transaction count must be an integer from 1 to 10." >&2
  exit 1
fi
if [[ "$network" != "mainnet" && "$network" != "sepolia" ]]; then
  echo "Network must be mainnet or sepolia." >&2
  exit 1
fi

umask 077
{
  printf 'wallet_address=%s\n' "$wallet_address"
  printf 'key_file=%s\n' "$key_file"
  printf 'destination_address=%s\n' "$destination_address"
  printf 'amount=%s\n' "$amount"
  printf 'network=%s\n' "$network"
  printf 'rpc_url=%s\n' "$rpc_url"
  printf 'num_transactions=%s\n' "$num_transactions"
} > "$CONFIG_FILE"
chmod 600 "$CONFIG_FILE"

if ! command -v node >/dev/null 2>&1 || ! command -v git >/dev/null 2>&1; then
  echo "Node.js and Git must be installed before continuing." >&2
  exit 1
fi

if [[ ! -d "$HOME/eclipse-deposit" ]]; then
  git clone https://github.com/Eclipse-Laboratories-Inc/eclipse-deposit.git "$HOME/eclipse-deposit"
fi
cd "$HOME/eclipse-deposit"
if ! command -v yarn >/dev/null 2>&1; then
  echo "Yarn is required. Install it with your package manager, then rerun." >&2
  exit 1
fi
if [[ ! -d node_modules ]]; then
  yarn install --frozen-lockfile
fi

cmd=(node bin/cli.js -k "$key_file" -d "$destination_address" -a "$amount" "--$network")
if [[ -n "$rpc_url" ]]; then
  cmd+=(-r "$rpc_url")
fi

printf '\nAbout to submit %s transaction(s) on %s.\n' "$num_transactions" "$network"
printf 'Destination: %s\nAmount per transaction: %s ETH\n' "$destination_address" "$amount"
read -r -p 'Type SEND to authorize these transactions: ' confirmation
if [[ "$confirmation" != "SEND" ]]; then
  echo "Cancelled; no transaction was submitted."
  exit 0
fi

for ((i=1; i<=num_transactions; i++)); do
  printf 'Submitting transaction %s/%s...\n' "$i" "$num_transactions"
  "${cmd[@]}"
done
echo "All requested transactions completed."
