import { readFileSync } from 'fs';
import { mainnet, sepolia } from 'viem/chains';

// RPC credentials are supplied through the environment, never committed.
export const NETWORK_CONFIG = {
  mainnet: {
    etherBridgeAddress: '0x83cB71D80078bf670b3EfeC6AD9E5E6407cD0fd1',
    chain: mainnet,
    rpc: process.env.MAINNET_RPC_URL || 'https://ethereum-rpc.publicnode.com',
  },
  sepolia: {
    etherBridgeAddress: '0x11b8db6bb77ad8cb9af09d0867bb6b92477dd68e',
    chain: sepolia,
    rpc: process.env.SEPOLIA_RPC_URL || 'https://ethereum-sepolia-rpc.publicnode.com',
  },
};

export function getPrivateKeyFromFile(filePath) {
  try {
    return readFileSync(filePath, 'utf8').trim();
  } catch (error) {
    throw new Error(`Failed to read private key from file: ${error.message}`);
  }
}
