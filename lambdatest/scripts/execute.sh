#!/bin/bash
# Enable debugging for troubleshooting
set -e

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion


# Install and use Node.js
NODE_VERSION="18"
# echo "✅ Using Node version $NODE_VERSION"
# nvm install $NODE_VERSION
nvm use $NODE_VERSION
# Set NODE_BINARY for Xcode
NODE_BINARY=$(command -v node)
# Clean Xcode environment
unset XCODE_ENV_FILE
echo "export NODE_BINARY=$NODE_BINARY" | tee .xcode.env .xcode.env.local

echo "✅ Using Node: $(node -v) from $(which node)"
echo "✅ Using Xcode: $(xcodebuild -version)"
echo "✅ Enforcing NODE_BINARY=$NODE_BINARY"

# Navigate to project directory
PROJECT_DIR="$PWD"
echo "Using project directory: $PROJECT_DIR"
cd "$PROJECT_DIR"

# Run the specified npm command
/Users/ltuser/.nvm/versions/node/v18.20.8/bin/npm run $1