# 不動産投資ランディングページコレクション

このリポジトリには、異なるターゲット向けの不動産投資ランディングページが含まれています。

## ページ一覧

- `index.html` - メインランディングページ
- `index_investor.html` - 投資家向けLP
- `index_family.html` - ファミリー向けLP
- `index_firsthome.html` - 初めてのマイホーム向けLP
- `index_multi.html` - 複合型LP

## ローカル開発

```bash
# 依存関係のインストール
npm install -g http-server

# 開発サーバー起動
npm run dev
```

ブラウザで `http://localhost:3000` を開きます。

## デプロイ

### GitHub Pagesへのデプロイ（推奨）

静的サイトなので、GitHub Pagesで簡単にデプロイできます。

```bash
# デプロイスクリプトを実行
./deploy-github.sh
```

または手動で：

```bash
# GitHubリポジトリ作成とプッシュ
gh repo create marketing-landing-pages --public --source=. --remote=origin --push

# GitHub Pages有効化
gh repo edit --enable-pages --pages-branch main --pages-source-path /
```

デプロイ後のURL:
- `https://YOUR_USERNAME.github.io/marketing-landing-pages/`

### Vercelへのデプロイ（オプション）

より高度な機能が必要な場合は、Vercelも使用できます。

```bash
./deploy.sh
```

## 技術スタック

- HTML5
- CSS3
- 静的サイト
