import { readFileSync } from 'fs';
import { mainnet, sepolia } from 'viem/chains';

// RPC credentials are supplied through the environment, never committed.
// Public endpoints are safe fallbacks for development and may be rate-limited.
export const NETWORK_CONFIG = {
  mainnet: {
    etherBridgeAddress: '0x83cB71D80078bf670b3EfeC6AD9E5E6407cD0fd1',
    chain: mainnet,
    rpc: process.env.MAINNET_RPC_URL || 'https://ethereum-rpc.publicnode.com',
  },
  sepolia: {
    etherBridgeAddress: '0x11b8db6bb77ad8cb9af09d0867bb6b92477dd68e',
    chain: sepolia,
    rpc:
      process.env.SEPOLIA_RPC_URL ||
      'https://ethereum-sepolia-rpc.publicnode.com',
  },
};

export function getPrivateKeyFromFile(filePath) {
  if (!filePath || typeof filePath !== 'string') {
    throw new Error('A private-key file path must be provided explicitly.');
  }
  try {
    const key = readFileSync(filePath, 'utf8').trim();
    if (!/^(0x)?[0-9a-fA-F]{64}$/.test(key)) {
      throw new Error(
        'Private-key file must contain exactly one 32-byte hexadecimal key.',
      );
    }
    return key;
  } catch (error) {
    throw new Error(`Failed to read a valid private key: ${error.message}`, {
      cause: error,
    });
  }
}
