#!/usr/bin/env sh
# 安装 nuwa-mends-the-sky 技能到 Agent 技能目录。
# 用法: sh ./scripts/install.sh [目标技能目录]
set -eu

HERE=$(cd "$(dirname "$0")" && pwd)
SRC="$HERE/../nuwa-mends-the-sky"
BASE="${1:-$HOME/.agents/skills}"

[ -d "$SRC" ] || { echo "找不到技能源目录: $SRC" >&2; exit 1; }

DST="$BASE/nuwa-mends-the-sky"
mkdir -p "$BASE"
rm -rf "$DST"
cp -R "$SRC" "$DST"

echo "[OK] 已安装: $DST"
echo "重启 Agent 或新开会话后生效。验证: 使用 \$nuwa-mends-the-sky 帮我准备期末复习"
