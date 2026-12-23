#!/bin/bash
# Install the Rainy Night theme for Omarchy using HTTPS

set -euo pipefail

echo "Installing Rainy Night theme..."

# omarchy theme install strips omarchy- / -theme and applies the theme automatically
omarchy theme install https://github.com/alihancaliskanx/omarchy-rainynight-theme.git

echo "Theme installed and applied! To re-apply later, run: omarchy theme set rainynight"
