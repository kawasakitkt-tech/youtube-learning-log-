param(
    [Parameter(Mandatory = $true)]
    [string]$Title,

    [string]$Url = "",
    [string]$Channel = ""
)

# 現在の日時を取得
$now = Get-Date
$year = $now.Year
$month = $now.Month.ToString("00")
$day = $now.Day.ToString("00")
$timestamp = $now.ToString("yyyy-MM-dd")

# ディレクトリパスを作成
$scriptDir = Split-Path -Parent $PSCommandPath
$projectDir = Split-Path -Parent $scriptDir
$logsDir = Join-Path $projectDir "logs" $year $month
$templateFile = Join-Path $projectDir "templates" "video-note-template.md"

# ディレクトリが存在しなければ作成
if (-not (Test-Path $logsDir)) {
    New-Item -ItemType Directory -Path $logsDir -Force | Out-Null
}

# ファイル名を作成
$fileName = "$timestamp`_$Title.md"
$filePath = Join-Path $logsDir $fileName

# テンプレートを読み込み
if (Test-Path $templateFile) {
    $content = Get-Content $templateFile -Raw
} else {
    Write-Error "テンプレートファイルが見つかりません: $templateFile"
    exit 1
}

# テンプレートの内容を置き換え
$content = $content -replace "{{TITLE}}", $Title
$content = $content -replace "{{DATE}}", $timestamp
$content = $content -replace "{{URL}}", $Url
$content = $content -replace "{{CHANNEL}}", $Channel

# ファイルを作成
Set-Content -Path $filePath -Value $content -Encoding UTF8

Write-Host "新しいノートを作成しました: $filePath" -ForegroundColor Green
