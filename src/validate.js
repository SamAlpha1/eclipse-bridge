import bs58 from 'bs58';

// Function to validate Solana address
export function validateSolanaAddress(address) {
  try {
    // Decode the base58 address
    const decoded = bs58.decode(address);

    // Check the length to ensure it's a valid Ed25519 public key
    if (decoded.length !== 32) {
      throw new Error('Invalid length for a Solana address.');
    }

    return true;
  } catch (error) {
    console.error(`Validation error: ${error.message}`);
    return false;
  }
}
