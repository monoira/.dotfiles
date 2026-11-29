#!/usr/bin/env bash

export NVM_DIR="$HOME/.nvm"
# shellcheck source=/dev/null
. "$NVM_DIR/nvm.sh"
nvm use --lts

echo "<--- installing oxfmt and oxlint... --->"
npm i -g oxlint oxfmt

echo "<--- installing nestjs cli... --->"
npm i -g @nestjs/cli
