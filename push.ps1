# my-blog 用 push ヘルパー
# 使い方: my-blog フォルダに置いて、PowerShell で .\push.ps1 と打つだけ
# 実行した場所がどこでも、このスクリプトのあるフォルダ（my-blog の root）に
# 移動してから三行を打つので、深いフォルダで git add . してしまう事故が起きない

Set-Location $PSScriptRoot

$status = git status --porcelain
if (-not $status) {
  Write-Host "変更なし。push するものがないよ。"
  exit
}

git add .
git status --short

$message = Read-Host "コミットメッセージを入力してね（例: Add: 第5号チェックリスト）"
if (-not $message) {
  Write-Host "メッセージが空なので中止したよ。add した分はそのまま残ってるから、コミットだけ後で打ってね。"
  exit
}

git commit -m $message
git push
Write-Host "push 完了。公開側の確認は Muse に声をかけてね。"
