#!/bin/bash

# デプロイスクリプト
set -e

echo "🚀 デプロイを開始します..."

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
echo "🔗 GitHubリポジトリを作成中..."
gh repo create marketing-landing-pages --public --source=. --remote=origin --push || {
    echo "⚠️  リポジトリが既に存在する可能性があります"
    echo "手動でGitHubにプッシュしてください："
    echo "  git remote add origin https://github.com/YOUR_USERNAME/marketing-landing-pages.git"
    echo "  git push -u origin main"
}

# 4. Vercelにデプロイ
echo "☁️  Vercelにデプロイ中..."
vercel --prod

echo "✅ デプロイ完了!"
echo ""
echo "次のURLでサイトにアクセスできます："
echo "（Vercelが表示したURLを確認してください）"
