# DineCraft - Interactive setup (Windows PowerShell)
# Run from project root: .\setup.ps1

Write-Host "`n=== DineCraft Setup ===" -ForegroundColor Cyan
Write-Host "Enter your MySQL and admin login details.`n"

$mysqlPassword = Read-Host "MySQL password (for user 'root' or your DB user)" -AsSecureString
$mysqlPasswordPlain = [Runtime.InteropServices.Marshal]::PtrToStringAuto(
  [Runtime.InteropServices.Marshal]::SecureStringToBSTR($mysqlPassword)
)

$dbUser = Read-Host "MySQL username [root]"
if ([string]::IsNullOrWhiteSpace($dbUser)) { $dbUser = "root" }

$adminEmail = Read-Host "Admin email (for admin dashboard login)"
$adminPass = Read-Host "Admin password (min 6 characters)" -AsSecureString
$adminPassPlain = [Runtime.InteropServices.Marshal]::PtrToStringAuto(
  [Runtime.InteropServices.Marshal]::SecureStringToBSTR($adminPass)
)

$adminFirst = Read-Host "Admin first name [Admin]"
if ([string]::IsNullOrWhiteSpace($adminFirst)) { $adminFirst = "Admin" }

$adminLast = Read-Host "Admin last name [DineCraft]"
if ([string]::IsNullOrWhiteSpace($adminLast)) { $adminLast = "DineCraft" }

$envPath = Join-Path $PSScriptRoot "backend\.env"
$jwt = -join ((48..57) + (65..90) + (97..122) | Get-Random -Count 32 | ForEach-Object { [char]$_ })
$jwtRefresh = -join ((48..57) + (65..90) + (97..122) | Get-Random -Count 32 | ForEach-Object { [char]$_ })

# Escape special chars in password for .env (basic)
$mysqlEscaped = $mysqlPasswordPlain -replace '\\', '\\' -replace '"', '\"'

$content = @"
PORT=5000
NODE_ENV=development

DB_HOST=localhost
DB_USER=$dbUser
DB_PASSWORD=$mysqlEscaped
DB_NAME=dinecraft
DB_PORT=3306

ADMIN_EMAIL=$adminEmail
ADMIN_PASSWORD=$adminPassPlain
ADMIN_FIRST_NAME=$adminFirst
ADMIN_LAST_NAME=$adminLast

JWT_SECRET=$jwt
JWT_REFRESH_SECRET=$jwtRefresh
JWT_EXPIRES_IN=1h
JWT_REFRESH_EXPIRES_IN=7d

FRONTEND_URL=http://localhost:5173
UPLOAD_PATH=uploads
"@

Set-Content -Path $envPath -Value $content -Encoding UTF8
Write-Host "`n✅ Wrote backend\.env" -ForegroundColor Green

Write-Host "`nChecking MySQL connection..." -ForegroundColor Yellow
Push-Location (Join-Path $PSScriptRoot "backend")
npm run check-db
if ($LASTEXITCODE -ne 0) {
  Pop-Location
  Write-Host "`nFix MySQL connection, then run: cd backend; npm run setup" -ForegroundColor Red
  exit 1
}

$runSchema = Read-Host "`nImport database schema now? (y/n) [y]"
if ($runSchema -ne 'n' -and $runSchema -ne 'N') {
  $schemaPath = Join-Path $PSScriptRoot "database\schema.sql"
  $seedPath = Join-Path $PSScriptRoot "database\seed.sql"
  Write-Host "Running schema.sql (enter MySQL password if prompted)..." -ForegroundColor Yellow
  Get-Content $schemaPath | mysql -u $dbUser -p
  if ($LASTEXITCODE -eq 0) {
    Write-Host "Running seed.sql..." -ForegroundColor Yellow
    Get-Content $seedPath | mysql -u $dbUser -p dinecraft
  }
}

Write-Host "`nCreating admin user..." -ForegroundColor Yellow
npm run setup
Pop-Location

Write-Host "`n=== Done ===" -ForegroundColor Green
Write-Host "1. Restart backend: cd backend; npm run dev"
Write-Host "2. Open http://localhost:5173/login"
Write-Host "3. Admin: $adminEmail + your admin password"
Write-Host "4. Customers: use Register with any email you choose`n"
