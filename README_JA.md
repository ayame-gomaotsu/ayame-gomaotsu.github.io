# ぷろていんのゴ魔乙ノート（仮）- 公開直前版

- GitHub: genin571（2026-11-28 作成確認済み）
- 公開URL: https://genin571.github.io/
- 方式: User site。リポジトリ名は `genin571.github.io`（astro.config.mjs の site 設定済み、base は不要）

## 残手順（あと3ステップ）

### 1. GitHubで空のリポジトリを作る
github.com → New repository
- Repository name: `genin571.github.io`
- Public を選択
- README / .gitignore / license は追加しない（空のまま Create）

### 2. このフォルダを push する
```
npm install
npm run build
git add .
git commit -m "Initial: Gomaotsu blog starter"
git branch -M main
git remote add origin https://github.com/genin571/genin571.github.io.git
git push -u origin main
```
※ push 時に GitHub ログインを求められます。パスワードではなく、
ブラウザ認証か Personal Access Token を使ってください。

### 3. Pages を有効化する
リポジトリ Settings → Pages → Build and deployment → Source: **GitHub Actions**
（ワークフロー `.github/workflows/deploy.yml` は同梱済み）
Actions が緑になったら https://genin571.github.io/ を開いて確認。

## 日々の更新
`src/content/blog/` に記事 .md を追加 → commit → push で自動公開。
記事の型は `templates/`、編集方針は `EDITORIAL.md` を参照。
サンプルの英語記事 (first-post.md など) は不要なら削除してください。
