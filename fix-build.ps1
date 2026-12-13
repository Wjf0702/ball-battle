# 球球大作战 Android 构建修复脚本
# 使用方法：右键 -> 使用 PowerShell 运行

Write-Host "=== 球球大作战构建修复 ===" -ForegroundColor Cyan

# 1. 关闭 Android Studio（如果开着会锁文件）
Write-Host "1. 尝试关闭 Android Studio..." -ForegroundColor Yellow
Get-Process -Name "studio64" -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep -Seconds 2

# 2. 停止 Gradle 守护进程
Write-Host "2. 停止 Gradle 守护进程..." -ForegroundColor Yellow
$projectDir = "D:\ball-battle-android"
& "$projectDir\gradlew.bat" --stop 2>$null
Start-Sleep -Seconds 2

# 3. 杀掉残留的 java/gradle 进程
Write-Host "3. 清理残留进程..." -ForegroundColor Yellow
Get-Process -Name java -ErrorAction SilentlyContinue | Stop-Process -Force
Get-Process -Name gradle -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep -Seconds 2

# 4. 清理项目构建缓存
Write-Host "4. 清理项目缓存..." -ForegroundColor Yellow
Remove-Item -Path "$projectDir\.gradle" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$projectDir\app\build" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$projectDir\app\.gradle" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$projectDir\app\.idea" -Recurse -Force -ErrorAction SilentlyContinue

# 5. 清理 Gradle 全局 transforms 缓存（只清理报错的）
Write-Host "5. 清理 Gradle transforms 缓存..." -ForegroundColor Yellow
$transformsDir = "C:\Users\$env:USERNAME\.gradle\caches\8.13\transforms"
if (Test-Path $transformsDir) {
    Remove-Item -Path "$transformsDir\b68e8b270320703b52df3b5bb78eea31" -Recurse -Force -ErrorAction SilentlyContinue
    Remove-Item -Path "$transformsDir\d680e08bc3ccf96d317dced3d6ba961c" -Recurse -Force -ErrorAction SilentlyContinue
}

Write-Host "=== 清理完成 ===" -ForegroundColor Green
Write-Host "现在重新打开 Android Studio，打开 $projectDir，然后 Build -> Build APK" -ForegroundColor Green
Pause
