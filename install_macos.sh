#!/bin/bash
set -euo pipefail
TARGET_DIR="${1:-$HOME/Desktop/Tianque-II}"
BASE_URL="https://github.com/huangbai-AI/tianque-ii/releases/download/v1.0.0"
PARTS=("Tianque-II-macOS-v1.0.0.tar.gz.part_aa" "Tianque-II-macOS-v1.0.0.tar.gz.part_ab" "Tianque-II-macOS-v1.0.0.tar.gz.part_ac" "Tianque-II-macOS-v1.0.0.tar.gz.part_ad")

mkdir -p "$TARGET_DIR/downloads"
cd "$TARGET_DIR/downloads"

echo "=== 下载《天阙Ⅱ》macOS 独立可玩版 (v1.0.0) ==="
echo "安装目录: $TARGET_DIR/Tianque-II-macOS"
curl -fL --progress-bar -o SHA256SUMS.txt "$BASE_URL/SHA256SUMS.txt"

for part in "${PARTS[@]}"; do
  echo "-> 下载 $part ..."
  curl -fL -C - --progress-bar -o "$part" "$BASE_URL/$part"
done

echo "=== 校验文件完整性 (SHA-256) ==="
shasum -a 256 -c SHA256SUMS.txt

echo "=== 正在解压游戏 ==="
cat Tianque-II-macOS-v1.0.0.tar.gz.part_* | tar -xzf - -C "$TARGET_DIR"
xattr -dr com.apple.quarantine "$TARGET_DIR/Tianque-II-macOS" 2>/dev/null || true
chmod +x "$TARGET_DIR/Tianque-II-macOS/开始游戏-天阙Ⅱ.command" "$TARGET_DIR/Tianque-II-macOS/launch_tianque.py"

echo ""
echo "✅ 安装完成！"
echo "游戏目录: $TARGET_DIR/Tianque-II-macOS"
echo "双击「开始游戏-天阙Ⅱ.command」即可直接游玩！"
open "$TARGET_DIR/Tianque-II-macOS" 2>/dev/null || true
