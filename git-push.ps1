git add .

git diff --cached --quiet

if ($LASTEXITCODE -eq 0) {
    Write-Host "변경된 내용이 없습니다."
    exit 0
}

git commit -m "HMI Update"

if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}

git push