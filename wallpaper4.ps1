# ==============================
# Company Wallpaper + Lock Screen Deployment
# Windows 10/11 Pro / Business
# ==============================

$Folder = "C:\ProgramData\CompanyBranding"
$ImagePath = "$Folder\wallpaper.png"
$Url = "https://iili.io/fS8jznp.png"

# Create folder
if (!(Test-Path $Folder)) {
    New-Item -ItemType Directory -Path $Folder -Force
}

# Download image
Invoke-WebRequest -Uri $Url -OutFile $ImagePath -UseBasicParsing

# ---- Desktop Wallpaper ----
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\PersonalizationCSP" `
/v DesktopImagePath /t REG_SZ /d $ImagePath /f

reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\PersonalizationCSP" `
/v DesktopImageUrl /t REG_SZ /d $ImagePath /f

reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\PersonalizationCSP" `
/v DesktopImageStatus /t REG_DWORD /d 1 /f

# ---- Lock Screen Wallpaper ----
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\PersonalizationCSP" `
/v LockScreenImagePath /t REG_SZ /d $ImagePath /f

reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\PersonalizationCSP" `
/v LockScreenImageUrl /t REG_SZ /d $ImagePath /f

reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\PersonalizationCSP" `
/v LockScreenImageStatus /t REG_DWORD /d 1 /f

# Restart Explorer to apply desktop changes
Stop-Process -Name explorer -Force
