#!/usr/bin/env bash
set -euo pipefail

# Install starship (official installer, non-interactive)
curl -fsSL https://starship.rs/install.sh | sudo sh -s -- -y

# Build ~/.config/starship.toml from toml.d/
mkdir -p ~/.config
zsh ./update.sh > /dev/null

# Enable the prompt in zsh and bash
grep -q 'starship init zsh' ~/.zshrc 2>/dev/null || echo 'eval "$(starship init zsh)"' >> ~/.zshrc
grep -q 'starship init bash' ~/.bashrc 2>/dev/null || echo 'eval "$(starship init bash)"' >> ~/.bashrc

# Report any config warnings/errors
starship print-config > /dev/null
echo "starship $(starship --version | head -1) ready"
