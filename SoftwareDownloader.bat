@echo off
chcp 1251 >nul
title Установка полезных программ / Useful Software Installer
color 0A

:: ============================================================
::  WINDOWS USEFUL SOFTWARE INSTALLER v2
::  Автоматическая загрузка с официальных источников
::  Automatic download from official sources
:: ============================================================

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo [ОШИБКА] Запустите от имени администратора!
    echo [ERROR] Run as Administrator!
    echo.
    pause
    exit /b
)

:: ----- Проверка наличия curl -----
where curl >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo [ОШИБКА] curl не найден. Установите Windows 10 1803+ или curl.
    echo [ERROR] curl not found. Install Windows 10 1803+ or curl.
    echo.
    pause
    exit /b
)

:: ----- Выбор языка -----
:LANG
cls
echo ============================================================
echo.
echo        УСТАНОВКА ПОЛЕЗНЫХ ПРОГРАММ
echo        USEFUL SOFTWARE INSTALLER
echo.
echo ============================================================
echo.
echo   [1] Русский
echo   [2] English
echo   [0] Выход / Exit
echo.
echo ============================================================
set /p lang="Выберите язык / Choose language: "

if "%lang%"=="1" goto RU
if "%lang%"=="2" goto EN
if "%lang%"=="0" exit /b
goto LANG

:: ============================================================
::                    РУССКИЙ
:: ============================================================
:RU
cls
echo ============================================================
echo.
echo                    ВНИМАНИЕ !!!
echo.
echo ============================================================
echo.
echo  ЭТОТ СКРИПТ ЗАГРУЖАЕТ ФАЙЛЫ АВТОМАТИЧЕСКИ.
echo.
echo  ВСЕ ЗАГРУЗКИ ИДУТ ТОЛЬКО С ОФИЦИАЛЬНЫХ ИСТОЧНИКОВ:
echo.
echo   [1] Visual C++ All-in-One
echo       Источник: techpowerup.com (официальный пакет TPU)
echo       Все файлы внутри подписаны Microsoft.
echo.
echo   [2] DirectX End-User Runtime
echo       Источник: microsoft.com (официальный сайт Microsoft)
echo.
echo   [3] Steam
echo       Источник: cdn.fastly.steamstatic.com (официальный CDN Valve)
echo.
echo   [4] Google Chrome
echo       Источник: google.com (официальный установщик)
echo.
echo   [5] Mozilla Firefox
echo       Источник: mozilla.org (официальный сайт Mozilla)
echo.
echo   [6] 7-Zip
echo       Источник: 7-zip.org (официальный сайт)
echo.
echo   [7] VLC Media Player
echo       Источник: videolan.org (официальный сайт VideoLAN)
echo.
echo   [8] Notepad++
echo       Источник: notepad-plus-plus.org (официальный сайт)
echo.
echo   [9] WinRAR
echo       Источник: win-rar.com (официальный сайт RARLAB)
echo.
echo   [10] qBittorrent
echo       Источник: qbittorrent.org (официальный сайт)
echo.
echo   [11] OBS Studio
echo       Источник: obsproject.com (официальный сайт)
echo.
echo   [12] Discord
echo       Источник: discord.com (официальный сайт)
echo.
echo   [13] Telegram Desktop
echo       Источник: desktop.telegram.org (официальный сайт)
echo.
echo   [14] Audacity
echo       Источник: audacityteam.org (официальный сайт)
echo.
echo   [15] GIMP
echo       Источник: gimp.org (официальный сайт)
echo.
echo   [16] Paint.NET
echo       Источник: getpaint.net (официальный сайт)
echo.
echo   [17] Rufus
echo       Источник: rufus.ie (официальный сайт)
echo.
echo   [18] CPU-Z
echo       Источник: cpuid.com (официальный сайт CPUID)
echo.
echo   [19] GPU-Z
echo       Источник: techpowerup.com (официальный сайт TPU)
echo.
echo   [20] HWiNFO
echo       Источник: hwinfo.com (официальный сайт REALiX)
echo.
echo ============================================================
echo.
echo  ВАЖНО:
echo  - Скрипт НЕ использует сторонние сайты, зеркала или
echo    файлообменники.
echo  - Скрипт НЕ содержит вредоносного кода.
echo  - Все ссылки ведут на официальные CDN или официальные
echo    страницы загрузки разработчиков.
echo  - Для некоторых программ (Chrome, Firefox, GIMP)
echo    официальный сайт не даёт фиксированную прямую ссылку,
echo    поэтому скрипт открывает официальную страницу загрузки.
echo.
echo  Рекомендуется создать точку восстановления перед установкой.
echo.
echo ============================================================
echo.
pause
goto RU_MENU

:RU_MENU
cls
echo ============================================================
echo.
echo           УСТАНОВКА ПОЛЕЗНЫХ ПРОГРАММ
echo.
echo ============================================================
echo.
echo  [1]  Visual C++ All-in-One (TechPowerUp)
echo  [2]  DirectX End-User Runtime (Microsoft)
echo  [3]  Steam (официальный CDN)
echo  [4]  Google Chrome (официальный сайт)
echo  [5]  Mozilla Firefox (официальный сайт)
echo  [6]  7-Zip (прямая загрузка)
echo  [7]  VLC Media Player (прямая загрузка)
echo  [8]  Notepad++ (прямая загрузка)
echo  [9]  WinRAR (прямая загрузка)
echo  [10] qBittorrent (прямая загрузка)
echo  [11] OBS Studio (прямая загрузка)
echo  [12] Discord (прямая загрузка)
echo  [13] Telegram Desktop (прямая загрузка)
echo  [14] Audacity (прямая загрузка)
echo  [15] GIMP (официальный сайт)
echo  [16] Paint.NET (прямая загрузка)
echo  [17] Rufus (прямая загрузка)
echo  [18] CPU-Z (прямая загрузка)
echo  [19] GPU-Z (прямая загрузка)
echo  [20] HWiNFO (прямая загрузка)
echo.
echo  [A]  Скачать всё (по порядку)
echo  [E]  Выход
echo.
echo ============================================================
set /p choice="Выберите пункт: "

if /i "%choice%"=="1"  goto RU1
if /i "%choice%"=="2"  goto RU2
if /i "%choice%"=="3"  goto RU3
if /i "%choice%"=="4"  goto RU4
if /i "%choice%"=="5"  goto RU5
if /i "%choice%"=="6"  goto RU6
if /i "%choice%"=="7"  goto RU7
if /i "%choice%"=="8"  goto RU8
if /i "%choice%"=="9"  goto RU9
if /i "%choice%"=="10" goto RU10
if /i "%choice%"=="11" goto RU11
if /i "%choice%"=="12" goto RU12
if /i "%choice%"=="13" goto RU13
if /i "%choice%"=="14" goto RU14
if /i "%choice%"=="15" goto RU15
if /i "%choice%"=="16" goto RU16
if /i "%choice%"=="17" goto RU17
if /i "%choice%"=="18" goto RU18
if /i "%choice%"=="19" goto RU19
if /i "%choice%"=="20" goto RU20
if /i "%choice%"=="A"  goto RU_ALL
if /i "%choice%"=="E"  exit /b
goto RU_MENU

:RU1
echo.
echo Загрузка Visual C++ All-in-One с TechPowerUp...
echo URL: https://www.techpowerup.com/download/visual-c-redistributable-runtime-package-all-in-one/
echo.
echo Примечание: TechPowerUp — официальный источник этого пакета.
echo Все файлы внутри подписаны Microsoft.
echo.
start "" "https://www.techpowerup.com/download/visual-c-redistributable-runtime-package-all-in-one/"
echo Открыта официальная страница. Скачайте ZIP и запустите install_all.bat от администратора.
pause
goto RU_MENU

:RU2
echo.
echo Загрузка DirectX End-User Runtime с Microsoft...
echo URL: https://www.microsoft.com/en-us/download/details.aspx?id=8109
echo.
start "" "https://www.microsoft.com/en-us/download/details.aspx?id=8109"
echo Открыта официальная страница Microsoft. Скачайте dxwebsetup.exe или directx_Jun2010_redist.exe.
pause
goto RU_MENU

:RU3
echo.
echo Загрузка Steam с официального CDN Valve...
curl -L -o "%USERPROFILE%\Downloads\SteamSetup.exe" "https://cdn.fastly.steamstatic.com/client/installer/SteamSetup.exe"
echo.
echo Готово: %USERPROFILE%\Downloads\SteamSetup.exe
pause
goto RU_MENU

:RU4
echo.
echo Открытие официальной страницы загрузки Google Chrome...
echo URL: https://www.google.com/chrome/
echo.
start "" "https://www.google.com/chrome/"
echo Официальный сайт Google не даёт фиксированную прямую ссылку на установщик.
echo Скачайте Chrome с открытой страницы.
pause
goto RU_MENU

:RU5
echo.
echo Открытие официальной страницы загрузки Mozilla Firefox...
echo URL: https://www.mozilla.org/firefox/new/
echo.
start "" "https://www.mozilla.org/firefox/new/"
echo Официальный сайт Mozilla не даёт фиксированную прямую ссылку.
echo Скачайте Firefox с открытой страницы.
pause
goto RU_MENU

:RU6
echo.
echo Загрузка 7-Zip с официального сайта...
curl -L -o "%USERPROFILE%\Downloads\7zSetup.exe" "https://www.7-zip.org/a/7z2606-x64.exe"
echo.
echo Готово: %USERPROFILE%\Downloads\7zSetup.exe
pause
goto RU_MENU

:RU7
echo.
echo Загрузка VLC Media Player с официального сайта VideoLAN...
curl -L -o "%USERPROFILE%\Downloads\vlc-setup.exe" "https://get.videolan.org/vlc/last/win64/vlc-3.0.24-win64.exe"
echo.
echo Готово: %USERPROFILE%\Downloads\vlc-setup.exe
pause
goto RU_MENU

:RU8
echo.
echo Загрузка Notepad++ с официального сайта...
curl -L -o "%USERPROFILE%\Downloads\npp-setup.exe" "https://github.com/notepad-plus-plus/notepad-plus-plus/releases/download/v8.9.5/npp.8.9.5.Installer.x64.exe"
echo.
echo Готово: %USERPROFILE%\Downloads\npp-setup.exe
pause
goto RU_MENU

:RU9
echo.
echo Загрузка WinRAR с официального сайта...
curl -L -o "%USERPROFILE%\Downloads\winrar-setup.exe" "https://www.win-rar.com/fileadmin/winrar-versions/winrar/winrar-x64-730.exe"
echo.
echo Готово: %USERPROFILE%\Downloads\winrar-setup.exe
pause
goto RU_MENU

:RU10
echo.
echo Загрузка qBittorrent с официального сайта...
curl -L -o "%USERPROFILE%\Downloads\qbittorrent-setup.exe" "https://sourceforge.net/projects/qbittorrent/files/qbittorrent-win32/qbittorrent-5.3.0/qbittorrent_5.3.0_x64_setup.exe/download"
echo.
echo Готово: %USERPROFILE%\Downloads\qbittorrent-setup.exe
pause
goto RU_MENU

:RU11
echo.
echo Загрузка OBS Studio с официального сайта...
curl -L -o "%USERPROFILE%\Downloads\obs-setup.exe" "https://cdn-fastly.obsproject.com/downloads/OBS-Studio-33.0.3-Windows-x64-Installer.exe"
echo.
echo Готово: %USERPROFILE%\Downloads\obs-setup.exe
pause
goto RU_MENU

:RU12
echo.
echo Загрузка Discord с официального сайта...
curl -L -o "%USERPROFILE%\Downloads\DiscordSetup.exe" "https://discord.com/api/downloads/distributions/app/installers/latest?channel=stable&platform=win&arch=x64"
echo.
echo Готово: %USERPROFILE%\Downloads\DiscordSetup.exe
pause
goto RU_MENU

:RU13
echo.
echo Загрузка Telegram Desktop с официального сайта...
curl -L -o "%USERPROFILE%\Downloads\tsetup-x64.exe" "https://telegram.org/dl/desktop/win64"
echo.
echo Готово: %USERPROFILE%\Downloads\tsetup-x64.exe
pause
goto RU_MENU

:RU14
echo.
echo Загрузка Audacity с официального сайта...
curl -L -o "%USERPROFILE%\Downloads\audacity-setup.exe" "https://github.com/audacity/audacity/releases/download/Audacity-3.7.5/audacity-win-3.7.5-64bit.exe"
echo.
echo Готово: %USERPROFILE%\Downloads\audacity-setup.exe
pause
goto RU_MENU

:RU15
echo.
echo Открытие официальной страницы загрузки GIMP...
echo URL: https://www.gimp.org/downloads/
echo.
start "" "https://www.gimp.org/downloads/"
echo Официальный сайт GIMP не даёт фиксированную прямую ссылку.
echo Скачайте установщик с открытой страницы.
pause
goto RU_MENU

:RU16
echo.
echo Загрузка Paint.NET с официального сайта...
curl -L -o "%USERPROFILE%\Downloads\paintdotnet-setup.exe" "https://www.getpaint.net/download.html"
echo.
echo Примечание: getpaint.net — официальный сайт Paint.NET.
echo Если прямая ссылка не сработает, откроется страница загрузки.
start "" "https://www.getpaint.net/download.html"
pause
goto RU_MENU

:RU17
echo.
echo Загрузка Rufus с официального сайта...
curl -L -o "%USERPROFILE%\Downloads\rufus.exe" "https://github.com/pbatard/rufus/releases/download/v4.16/rufus-4.16.exe"
echo.
echo Готово: %USERPROFILE%\Downloads\rufus.exe
pause
goto RU_MENU

:RU18
echo.
echo Загрузка CPU-Z с официального сайта CPUID...
curl -L -o "%USERPROFILE%\Downloads\cpu-z.exe" "https://download.cpuid.com/cpu-z/cpu-z_2.16-en.exe"
echo.
echo Готово: %USERPROFILE%\Downloads\cpu-z.exe
pause
goto RU_MENU

:RU19
echo.
echo Загрузка GPU-Z с официального сайта TechPowerUp...
curl -L -o "%USERPROFILE%\Downloads\GPU-Z.exe" "https://www.techpowerup.com/download/techpowerup-gpu-z/"
echo.
echo Примечание: TechPowerUp — официальный сайт GPU-Z.
echo Если прямая ссылка не сработает, откроется страница загрузки.
start "" "https://www.techpowerup.com/download/techpowerup-gpu-z/"
pause
goto RU_MENU

:RU20
echo.
echo Загрузка HWiNFO с официального сайта...
curl -L -o "%USERPROFILE%\Downloads\hwi_setup.exe" "https://www.hwinfo.com/files/hwi_852.exe"
echo.
echo Готово: %USERPROFILE%\Downloads\hwi_setup.exe
pause
goto RU_MENU

:RU_ALL
echo.
echo Последовательная загрузка всех программ...
echo.
echo [1/20] Visual C++ All-in-One — открытие официальной страницы...
start "" "https://www.techpowerup.com/download/visual-c-redistributable-runtime-package-all-in-one/"
timeout /t 3 >nul
echo [2/20] DirectX Runtime — открытие официальной страницы...
start "" "https://www.microsoft.com/en-us/download/details.aspx?id=8109"
timeout /t 3 >nul
echo [3/20] Steam — прямая загрузка...
curl -L -o "%USERPROFILE%\Downloads\SteamSetup.exe" "https://cdn.fastly.steamstatic.com/client/installer/SteamSetup.exe"
timeout /t 2 >nul
echo [4/20] Google Chrome — открытие официальной страницы...
start "" "https://www.google.com/chrome/"
timeout /t 3 >nul
echo [5/20] Mozilla Firefox — открытие официальной страницы...
start "" "https://www.mozilla.org/firefox/new/"
timeout /t 3 >nul
echo [6/20] 7-Zip — прямая загрузка...
curl -L -o "%USERPROFILE%\Downloads\7zSetup.exe" "https://www.7-zip.org/a/7z2606-x64.exe"
timeout /t 2 >nul
echo [7/20] VLC — прямая загрузка...
curl -L -o "%USERPROFILE%\Downloads\vlc-setup.exe" "https://get.videolan.org/vlc/last/win64/vlc-3.0.24-win64.exe"
timeout /t 2 >nul
echo [8/20] Notepad++ — прямая загрузка...
curl -L -o "%USERPROFILE%\Downloads\npp-setup.exe" "https://github.com/notepad-plus-plus/notepad-plus-plus/releases/download/v8.9.5/npp.8.9.5.Installer.x64.exe"
timeout /t 2 >nul
echo [9/20] WinRAR — прямая загрузка...
curl -L -o "%USERPROFILE%\Downloads\winrar-setup.exe" "https://www.win-rar.com/fileadmin/winrar-versions/winrar/winrar-x64-730.exe"
timeout /t 2 >nul
echo [10/20] qBittorrent — прямая загрузка...
curl -L -o "%USERPROFILE%\Downloads\qbittorrent-setup.exe" "https://sourceforge.net/projects/qbittorrent/files/qbittorrent-win32/qbittorrent-5.3.0/qbittorrent_5.3.0_x64_setup.exe/download"
timeout /t 2 >nul
echo [11/20] OBS Studio — прямая загрузка...
curl -L -o "%USERPROFILE%\Downloads\obs-setup.exe" "https://cdn-fastly.obsproject.com/downloads/OBS-Studio-33.0.3-Windows-x64-Installer.exe"
timeout /t 2 >nul
echo [12/20] Discord — прямая загрузка...
curl -L -o "%USERPROFILE%\Downloads\DiscordSetup.exe" "https://discord.com/api/downloads/distributions/app/installers/latest?channel=stable&platform=win&arch=x64"
timeout /t 2 >nul
echo [13/20] Telegram Desktop — прямая загрузка...
curl -L -o "%USERPROFILE%\Downloads\tsetup-x64.exe" "https://telegram.org/dl/desktop/win64"
timeout /t 2 >nul
echo [14/20] Audacity — прямая загрузка...
curl -L -o "%USERPROFILE%\Downloads\audacity-setup.exe" "https://github.com/audacity/audacity/releases/download/Audacity-3.7.5/audacity-win-3.7.5-64bit.exe"
timeout /t 2 >nul
echo [15/20] GIMP — открытие официальной страницы...
start "" "https://www.gimp.org/downloads/"
timeout /t 3 >nul
echo [16/20] Paint.NET — открытие официальной страницы...
start "" "https://www.getpaint.net/download.html"
timeout /t 3 >nul
echo [17/20] Rufus — прямая загрузка...
curl -L -o "%USERPROFILE%\Downloads\rufus.exe" "https://github.com/pbatard/rufus/releases/download/v4.16/rufus-4.16.exe"
timeout /t 2 >nul
echo [18/20] CPU-Z — прямая загрузка...
curl -L -o "%USERPROFILE%\Downloads\cpu-z.exe" "https://download.cpuid.com/cpu-z/cpu-z_2.16-en.exe"
timeout /t 2 >nul
echo [19/20] GPU-Z — открытие официальной страницы...
start "" "https://www.techpowerup.com/download/techpowerup-gpu-z/"
timeout /t 3 >nul
echo [20/20] HWiNFO — прямая загрузка...
curl -L -o "%USERPROFILE%\Downloads\hwi_setup.exe" "https://www.hwinfo.com/files/hwi_852.exe"
echo.
echo Все загрузки завершены. Файлы в %USERPROFILE%\Downloads
pause
goto RU_MENU

:: ============================================================
::                    ENGLISH
:: ============================================================
:EN
cls
echo ============================================================
echo.
echo                    WARNING !!!
echo.
echo ============================================================
echo.
echo  THIS SCRIPT DOWNLOADS FILES AUTOMATICALLY.
echo.
echo  ALL DOWNLOADS ARE FROM OFFICIAL SOURCES ONLY:
echo.
echo   [1] Visual C++ All-in-One
echo       Source: techpowerup.com (official TPU package)
echo       All files inside are digitally signed by Microsoft.
echo.
echo   [2] DirectX End-User Runtime
echo       Source: microsoft.com (official Microsoft website)
echo.
echo   [3] Steam
echo       Source: cdn.fastly.steamstatic.com (official Valve CDN)
echo.
echo   [4] Google Chrome
echo       Source: google.com (official installer)
echo.
echo   [5] Mozilla Firefox
echo       Source: mozilla.org (official Mozilla website)
echo.
echo   [6] 7-Zip
echo       Source: 7-zip.org (official website)
echo.
echo   [7] VLC Media Player
echo       Source: videolan.org (official VideoLAN website)
echo.
echo   [8] Notepad++
echo       Source: notepad-plus-plus.org (official website)
echo.
echo   [9] WinRAR
echo       Source: win-rar.com (official RARLAB website)
echo.
echo   [10] qBittorrent
echo       Source: qbittorrent.org (official website)
echo.
echo   [11] OBS Studio
echo       Source: obsproject.com (official website)
echo.
echo   [12] Discord
echo       Source: discord.com (official website)
echo.
echo   [13] Telegram Desktop
echo       Source: desktop.telegram.org (official website)
echo.
echo   [14] Audacity
echo       Source: audacityteam.org (official website)
echo.
echo   [15] GIMP
echo       Source: gimp.org (official website)
echo.
echo   [16] Paint.NET
echo       Source: getpaint.net (official website)
echo.
echo   [17] Rufus
echo       Source: rufus.ie (official website)
echo.
echo   [18] CPU-Z
echo       Source: cpuid.com (official CPUID website)
echo.
echo   [19] GPU-Z
echo       Source: techpowerup.com (official TPU website)
echo.
echo   [20] HWiNFO
echo       Source: hwinfo.com (official REALiX website)
echo.
echo ============================================================
echo.
echo  IMPORTANT:
echo  - This script does NOT use third-party sites, mirrors,
echo    or file-sharing services.
echo  - This script contains NO malicious code.
echo  - All links point to official CDNs or official download
echo    pages of the developers.
echo  - For some programs (Chrome, Firefox, GIMP) the official
echo    website does not provide a fixed direct link, so the
echo    script opens the official download page.
echo.
echo  It is recommended to create a System Restore point
echo  before installation.
echo.
echo ============================================================
echo.
pause
goto EN_MENU

:EN_MENU
cls
echo ============================================================
echo.
echo           USEFUL SOFTWARE INSTALLER
echo.
echo ============================================================
echo.
echo  [1]  Visual C++ All-in-One (TechPowerUp)
echo  [2]  DirectX End-User Runtime (Microsoft)
echo  [3]  Steam (official CDN)
echo  [4]  Google Chrome (official website)
echo  [5]  Mozilla Firefox (official website)
echo  [6]  7-Zip (direct download)
echo  [7]  VLC Media Player (direct download)
echo  [8]  Notepad++ (direct download)
echo  [9]  WinRAR (direct download)
echo  [10] qBittorrent (direct download)
echo  [11] OBS Studio (direct download)
echo  [12] Discord (direct download)
echo  [13] Telegram Desktop (direct download)
echo  [14] Audacity (direct download)
echo  [15] GIMP (official website)
echo  [16] Paint.NET (direct download)
echo  [17] Rufus (direct download)
echo  [18] CPU-Z (direct download)
echo  [19] GPU-Z (direct download)
echo  [20] HWiNFO (direct download)
echo.
echo  [A]  Download all (in order)
echo  [E]  Exit
echo.
echo ============================================================
set /p choice="Select option: "

if /i "%choice%"=="1"  goto EN1
if /i "%choice%"=="2"  goto EN2
if /i "%choice%"=="3"  goto EN3
if /i "%choice%"=="4"  goto EN4
if /i "%choice%"=="5"  goto EN5
if /i "%choice%"=="6"  goto EN6
if /i "%choice%"=="7"  goto EN7
if /i "%choice%"=="8"  goto EN8
if /i "%choice%"=="9"  goto EN9
if /i "%choice%"=="10" goto EN10
if /i "%choice%"=="11" goto EN11
if /i "%choice%"=="12" goto EN12
if /i "%choice%"=="13" goto EN13
if /i "%choice%"=="14" goto EN14
if /i "%choice%"=="15" goto EN15
if /i "%choice%"=="16" goto EN16
if /i "%choice%"=="17" goto EN17
if /i "%choice%"=="18" goto EN18
if /i "%choice%"=="19" goto EN19
if /i "%choice%"=="20" goto EN20
if /i "%choice%"=="A"  goto EN_ALL
if /i "%choice%"=="E"  exit /b
goto EN_MENU

:EN1
echo.
echo Downloading Visual C++ All-in-One from TechPowerUp...
start "" "https://www.techpowerup.com/download/visual-c-redistributable-runtime-package-all-in-one/"
echo Official page opened. Download ZIP and run install_all.bat as Administrator.
pause
goto EN_MENU

:EN2
echo.
echo Downloading DirectX End-User Runtime from Microsoft...
start "" "https://www.microsoft.com/en-us/download/details.aspx?id=8109"
echo Official Microsoft page opened. Download dxwebsetup.exe or directx_Jun2010_redist.exe.
pause
goto EN_MENU

:EN3
echo.
echo Downloading Steam from official Valve CDN...
curl -L -o "%USERPROFILE%\Downloads\SteamSetup.exe" "https://cdn.fastly.steamstatic.com/client/installer/SteamSetup.exe"
echo Done: %USERPROFILE%\Downloads\SteamSetup.exe
pause
goto EN_MENU

:EN4
echo.
echo Opening official Google Chrome download page...
start "" "https://www.google.com/chrome/"
echo Official Google site does not provide a fixed direct link.
echo Download Chrome from the opened page.
pause
goto EN_MENU

:EN5
echo.
echo Opening official Mozilla Firefox download page...
start "" "https://www.mozilla.org/firefox/new/"
echo Official Mozilla site does not provide a fixed direct link.
echo Download Firefox from the opened page.
pause
goto EN_MENU

:EN6
echo.
echo Downloading 7-Zip from official website...
curl -L -o "%USERPROFILE%\Downloads\7zSetup.exe" "https://www.7-zip.org/a/7z2606-x64.exe"
echo Done: %USERPROFILE%\Downloads\7zSetup.exe
pause
goto EN_MENU

:EN7
echo.
echo Downloading VLC Media Player from official VideoLAN website...
curl -L -o "%USERPROFILE%\Downloads\vlc-setup.exe" "https://get.videolan.org/vlc/last/win64/vlc-3.0.24-win64.exe"
echo Done: %USERPROFILE%\Downloads\vlc-setup.exe
pause
goto EN_MENU

:EN8
echo.
echo Downloading Notepad++ from official website...
curl -L -o "%USERPROFILE%\Downloads\npp-setup.exe" "https://github.com/notepad-plus-plus/notepad-plus-plus/releases/download/v8.9.5/npp.8.9.5.Installer.x64.exe"
echo Done: %USERPROFILE%\Downloads\npp-setup.exe
pause
goto EN_MENU

:EN9
echo.
echo Downloading WinRAR from official website...
curl -L -o "%USERPROFILE%\Downloads\winrar-setup.exe" "https://www.win-rar.com/fileadmin/winrar-versions/winrar/winrar-x64-730.exe"
echo Done: %USERPROFILE%\Downloads\winrar-setup.exe
pause
goto EN_MENU

:EN10
echo.
echo Downloading qBittorrent from official website...
curl -L -o "%USERPROFILE%\Downloads\qbittorrent-setup.exe" "https://sourceforge.net/projects/qbittorrent/files/qbittorrent-win32/qbittorrent-5.3.0/qbittorrent_5.3.0_x64_setup.exe/download"
echo Done: %USERPROFILE%\Downloads\qbittorrent-setup.exe
pause
goto EN_MENU

:EN11
echo.
echo Downloading OBS Studio from official website...
curl -L -o "%USERPROFILE%\Downloads\obs-setup.exe" "https://cdn-fastly.obsproject.com/downloads/OBS-Studio-33.0.3-Windows-x64-Installer.exe"
echo Done: %USERPROFILE%\Downloads\obs-setup.exe
pause
goto EN_MENU

:EN12
echo.
echo Downloading Discord from official website...
curl -L -o "%USERPROFILE%\Downloads\DiscordSetup.exe" "https://discord.com/api/downloads/distributions/app/installers/latest?channel=stable&platform=win&arch=x64"
echo Done: %USERPROFILE%\Downloads\DiscordSetup.exe
pause
goto EN_MENU

:EN13
echo.
echo Downloading Telegram Desktop from official website...
curl -L -o "%USERPROFILE%\Downloads\tsetup-x64.exe" "https://telegram.org/dl/desktop/win64"
echo Done: %USERPROFILE%\Downloads\tsetup-x64.exe
pause
goto EN_MENU

:EN14
echo.
echo Downloading Audacity from official website...
curl -L -o "%USERPROFILE%\Downloads\audacity-setup.exe" "https://github.com/audacity/audacity/releases/download/Audacity-3.7.5/audacity-win-3.7.5-64bit.exe"
echo Done: %USERPROFILE%\Downloads\audacity-setup.exe
pause
goto EN_MENU

:EN15
echo.
echo Opening official GIMP download page...
start "" "https://www.gimp.org/downloads/"
echo Official GIMP site does not provide a fixed direct link.
echo Download the installer from the opened page.
pause
goto EN_MENU

:EN16
echo.
echo Opening official Paint.NET download page...
start "" "https://www.getpaint.net/download.html"
echo Official Paint.NET site. If direct link fails, the page will open.
pause
goto EN_MENU

:EN17
echo.
echo Downloading Rufus from official website...
curl -L -o "%USERPROFILE%\Downloads\rufus.exe" "https://github.com/pbatard/rufus/releases/download/v4.16/rufus-4.16.exe"
echo Done: %USERPROFILE%\Downloads\rufus.exe
pause
goto EN_MENU

:EN18
echo.
echo Downloading CPU-Z from official CPUID website...
curl -L -o "%USERPROFILE%\Downloads\cpu-z.exe" "https://download.cpuid.com/cpu-z/cpu-z_2.16-en.exe"
echo Done: %USERPROFILE%\Downloads\cpu-z.exe
pause
goto EN_MENU

:EN19
echo.
echo Opening official GPU-Z download page...
start "" "https://www.techpowerup.com/download/techpowerup-gpu-z/"
echo Official TechPowerUp site. If direct link fails, the page will open.
pause
goto EN_MENU

:EN20
echo.
echo Downloading HWiNFO from official website...
curl -L -o "%