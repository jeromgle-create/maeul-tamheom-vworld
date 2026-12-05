$ErrorActionPreference = "Stop"
$RepoName = "maeul-tamheom-vworld"

Write-Host "1. Git 초기화 및 커밋 중..." -ForegroundColor Cyan
if (-not (Test-Path ".git")) {
    git init -b main
}
git add .
git commit -m "Deploy maeul-tamheom-vworld app"

Write-Host "2. GitHub 저장소 생성 및 푸시..." -ForegroundColor Cyan
gh repo create $RepoName --public --source=. --remote=origin --push

Write-Host "3. Vercel 프로덕션 배포 실행..." -ForegroundColor Cyan
$env:NODE_USE_SYSTEM_CA = "1"
vercel --prod --yes

Write-Host "배포가 완료되었습니다!" -ForegroundColor Green
