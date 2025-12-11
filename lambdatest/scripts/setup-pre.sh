#!/bin/bash


# Install nvm
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.35.3/install.sh | bash

# Load nvm
export NVM_DIR="$HOME/.nvm"
if [ -s "$NVM_DIR/nvm.sh" ]; then
  . "$NVM_DIR/nvm.sh"
else
  echo "Error: nvm.sh not found. Ensure nvm was installed correctly."
  exit 1
fi

# (Optional) Use Node version from .nvmrc if present
if [ -f ".nvmrc" ]; then
  nvm install
  nvm use
else
  nvm install 18
  nvm use 18
fi

# Init Ruby env
eval "$(rbenv init -)"
rbenv global 3.2.2

echo "Verifying Ruby version..."
ruby -v

# Install Ruby dependencies
gem install bundler:2.6.8
bundle install --path vendor/bundle

# Clean DerivedData
rm -rf ~/Library/Developer/Xcode/DerivedData

# Fix locale
export LANG=en_US.UTF-8
npm install --save-dev @react-native-community/cli
# Install JS deps
npm install

# Confirm react-native path
if [ ! -f node_modules/react-native/scripts/react_native_pods.rb ]; then
  echo "Error: react-native not found. Check your dependencies."
  exit 1
fi

# Run pod install through npm script
npm run podInstall:ios