#!/bin/bash

# GitHub Pages デプロイスクリプト
set -e

echo "🚀 GitHub Pagesへのデプロイを開始します..."

# 1. Gitリポジトリの初期化
echo "📦 Gitリポジトリを初期化中..."
if [ ! -d .git ]; then
    git init
    git branch -m main
fi

# 2. ファイルをコミット
echo "📝 ファイルをコミット中..."
git add .
git commit -m "Initial commit: 不動産投資LP集" || echo "すでにコミット済み"

# 3. GitHubリポジトリを作成してプッシュ
echo "🔗 GitHubリポジトリを作成してプッシュ中..."
gh repo create marketing-landing-pages --public --source=. --remote=origin --push

# 4. GitHub Pagesを有効化
echo "🌐 GitHub Pagesを有効化中..."
gh repo edit --enable-pages --pages-branch main --pages-source-path /

echo ""
echo "✅ デプロイ完了!"
echo ""
echo "📍 サイトのURL:"
echo "   https://YOUR_USERNAME.github.io/marketing-landing-pages/"
echo ""
echo "ページ一覧:"
echo "   - index.html (メインLP)"
echo "   - index_investor.html (投資家向けLP)"
echo "   - index_family.html (ファミリー向けLP)"
echo "   - index_firsthome.html (初めてのマイホーム向けLP)"
echo "   - index_multi.html (複合型LP)"
echo ""
echo "💡 GitHub Pagesの設定確認:"
echo "   https://github.com/YOUR_USERNAME/marketing-landing-pages/settings/pages"
