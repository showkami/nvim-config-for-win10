#!/bin/bash
# neovim設定を開発端末にインストールするスクリプト
# 使い方: bash setup.sh

NVIM_CONFIG_DIR="/c/Users/b1435519/AppData/Local/nvim"

# 既存設定のバックアップ
if [ -d "$NVIM_CONFIG_DIR" ]; then
  echo "既存の設定をバックアップ: ${NVIM_CONFIG_DIR}.bak"
  mv "$NVIM_CONFIG_DIR" "${NVIM_CONFIG_DIR}.bak"
fi

# 設定ファイルをコピー
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$NVIM_CONFIG_DIR/lua/plugins"
cp "$SCRIPT_DIR/init.lua" "$NVIM_CONFIG_DIR/"
cp "$SCRIPT_DIR/lua/plugins/"*.lua "$NVIM_CONFIG_DIR/lua/plugins/"

# gitのSSL検証を無効化（社内プロキシ対策 — lazy.nvimのプラグインcloneに必要）
git config --global http.sslVerify false

echo "設定をインストールしました: $NVIM_CONFIG_DIR"
echo "nvimを起動すると、lazy.nvimが自動でプラグインをインストールします"
