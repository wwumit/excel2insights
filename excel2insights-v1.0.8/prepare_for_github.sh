#!/bin/bash
set -e

echo "准备Excel2Insights v1.0.8上传到GitHub"
echo "=========================================="

# 检查必要文件
echo "📋 检查必要文件:"
required_files=(
    "excel2insights.py"
    "__init__.py"
    "SKILL.md"
    "INSTALL.md"
    "VERSION.txt"
    "README.md"
    "LICENSE"
)

all_files_exist=true
for file in "${required_files[@]}"; do
    if [ -f "$file" ]; then
        echo "  ✅ $file"
    else
        echo "  ❌ $file (缺失)"
        all_files_exist=false
    fi
done

if [ "$all_files_exist" = false ]; then
    echo "❌ 缺失必要文件，请先创建缺失的文件"
    exit 1
fi

echo ""
echo "✅ 所有必要文件都存在"

# 创建GitHub上传包
echo ""
echo "📦 创建GitHub上传包..."
ZIP_FILE="excel2insights-v1.0.8-github.zip"

rm -f "$ZIP_FILE" 2>/dev/null || true

zip -r "$ZIP_FILE" \
    excel2insights.py \
    __init__.py \
    SKILL.md \
    INSTALL.md \
    VERSION.txt \
    README.md \
    LICENSE \
    prepare_for_github.sh

echo ""
echo "🎉 GitHub上传包创建完成: $ZIP_FILE"
echo "📏 文件大小: $(du -h "$ZIP_FILE" | cut -f1)"

echo ""
echo "🚀 下一步:"
echo "1. 在GitHub创建新仓库: https://github.com/new"
echo "2. 仓库名称建议: excel2insights"
echo "3. 描述: 纯本地Excel数据分析工具 | ClawHub HIGH CONFIDENCE安全评级"
echo "4. 上传文件或使用Git命令"
echo ""
echo "📋 Git命令参考:"
echo "git init"
echo "git add ."
echo "git commit -m '初始提交: Excel2Insights v1.0.8 - ClawHub HIGH CONFIDENCE安全评级'"
echo "git remote add origin https://github.com/你的用户名/excel2insights.git"
echo "git branch -M main"
echo "git push -u origin main"
