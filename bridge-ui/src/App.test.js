import { render, screen } from '@testing-library/react';
import App from './App';

test('renders the Eclipse deposit form', () => {
  render(<App />);

  expect(
    screen.getByRole('heading', { name: /deposit to eclipse/i }),
  ).toBeInTheDocument();
  expect(
    screen.getByPlaceholderText(/solana destination address/i),
  ).toBeInTheDocument();
  expect(screen.getByPlaceholderText(/amount in ether/i)).toBeInTheDocument();
  expect(screen.getByRole('button', { name: /deposit/i })).toBeInTheDocument();
});
