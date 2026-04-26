#!/usr/bin/env bash
#
# 章回体记忆系统 装入脚本
#
# 用法：
#   bash install.sh                  # 装于当前工作目录
#   bash install.sh /path/to/project # 装于指定项目
#
# 装毕：于 ~/.claude/projects/<编码路径>/memory/ 处建四册、二模板、一总目

set -euo pipefail

# ---------- 解析参数 ----------
TARGET_PROJECT="${1:-$PWD}"

if [[ ! -d "$TARGET_PROJECT" ]]; then
  echo "【报错】目标项目不存在：$TARGET_PROJECT" >&2
  exit 1
fi

# 取绝对路径
TARGET_PROJECT="$(cd "$TARGET_PROJECT" && pwd)"

# ---------- 编码路径 ----------
# Claude Code 之约：路径中 / 替为 -，全路径作目录名
ENCODED_PATH="$(echo "$TARGET_PROJECT" | sed 's|/|-|g')"
MEMORY_ROOT="$HOME/.claude/projects/${ENCODED_PATH}/memory"

# ---------- 定位包之根 ----------
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PKG_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

if [[ ! -d "$PKG_ROOT/模板" ]]; then
  echo "【报错】包结构异常，找不到模板目录：$PKG_ROOT/模板" >&2
  exit 1
fi

# ---------- 报状 ----------
echo "【启程】章回体记忆系统装入中"
echo "  目标项目： $TARGET_PROJECT"
echo "  记忆所至： $MEMORY_ROOT"
echo "  包之所在： $PKG_ROOT"
echo

# ---------- 检测既有 ----------
if [[ -e "$MEMORY_ROOT/MEMORY.md" ]]; then
  echo "【告】目标处已有 MEMORY.md。"
  read -r -p "  覆之乎？(y/N) " ans
  if [[ "$ans" != "y" && "$ans" != "Y" ]]; then
    echo "【止】未动既有之物，安装中止。"
    exit 0
  fi
fi

# ---------- 立目录 ----------
echo "【一作】立四册与模板目录"
mkdir -p "$MEMORY_ROOT"/{正册,副册,又副册,外传,_模板}

# ---------- 移模板 ----------
echo "【二作】移二模板入册"
cp "$PKG_ROOT/模板/章回模板.md" "$MEMORY_ROOT/_模板/章回模板.md"
cp "$PKG_ROOT/模板/记忆模板.md" "$MEMORY_ROOT/_模板/记忆模板.md"

# ---------- 立总目 ----------
echo "【三作】立总目 MEMORY.md"
cp "$PKG_ROOT/模板/总目模板.md" "$MEMORY_ROOT/MEMORY.md"

# ---------- 验之 ----------
echo
echo "【验】检视所立之物："
find "$MEMORY_ROOT" -type f -o -type d | sort | sed "s|$HOME|~|"

echo
echo "【功成】章回体记忆系统已装入。下一步："
echo "  1. 启 Claude Code 于 $TARGET_PROJECT"
echo "  2. 命之云：'用章回体记此事'"
echo "  3. Claude 将依模板而书"
