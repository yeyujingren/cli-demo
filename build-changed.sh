#!/bin/bash

# GitLab 专用配置
# REF_BRANCH="master" # 对比的分支
# CHANGED_FILES=$(git diff --name-only HEAD..origin/$REF_BRANCH 2>/dev/null || git diff --name-only HEAD)
echo "🔨 Building package in: demo"
# declare -A PACKAGE_MAP

# for file in $CHANGED_FILES; do
#   [ ! -f "$file" ] && continue

#   dir=$(dirname "$file")
#   while [ "$dir" != "." ]; do
#     if [ -f "$dir/package.json" ]; then
#       # 在 GitLab Runner 中打印日志
#       echo "📦 Found package.json at: $dir/package.json"
#       PACKAGE_MAP["$dir/package.json"]=1
#       break
#     fi
#     dir=$(dirname "$dir")
#   done
# done

# # 无变更时跳过构建
# if [ ${#PACKAGE_MAP[@]} -eq 0 ]; then
#   echo "🟢 No packages need to be built"
#   exit 0
# fi

# for pkg in "${!PACKAGE_MAP[@]}"; do
#   pkg_dir=$(dirname "$pkg")
#   echo "🔨 Building package in: $pkg_dir"
#   (
#     cd "$pkg_dir" || exit 1
#     npm install --prefer-offline && npm run build
#   ) || exit 1 # 任一构建失败则终止
# done