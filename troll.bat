@echo off
setlocal enabledelayedexpansion
title UFO SOFTWARE.COM - DONGA.EDU.VN DATABASE BREACH
color 0A

:: Tu dong phong to toan man hinh
powershell -command "$wshell = New-Object -ComObject wscript.shell; $wshell.SendKeys('%%{ENTER}')" >nul 2>&1
timeout /t 1 /nobreak >nul

:: Danh sach ten va khoa gia lap
set "names[0]=hung"
set "names[1]=minh"
set "names[2]=anh"
set "names[3]=tuan"
set "names[4]=nam"
set "names[5]=khanh"
set "names[6]=duc"
set "names[7]=vy"
set "names[8]=linh"
set "names[9]=hoang"
set "names[10]=phuong"
set "names[11]=thao"
set "names[12]=khoa"
set "names[13]=huy"
set "names[14]=trung"

set "depts[0]=CNTT"
set "depts[1]=QTKD"
set "depts[2]=NNA"
set "depts[3]=DU_LICH"
set "depts[4]=DIEU_DUONG"
set "depts[5]=KT_OTO"

:: Giai doan 1: Ket noi va quet cong
cls
echo.
echo  =====================================================================
echo                   [ UFO SOFTWARE.COM - SYSTEM BREACH ]
echo  =====================================================================
echo   [!] TARGET: DONGA.EDU.VN STUDENT MANAGEMENT SYSTEM (PORT 3306)
echo   [!] LOCAL HOST: %USERNAME%@%COMPUTERNAME%
echo   [!] STATUS: CONNECTING TO REMOTE SQL SERVER...
timeout /t 1 /nobreak >nul
echo   [OK] HANDSHAKE SUCCESSFUL - BYPASSING FIREWALL...
timeout /t 1 /nobreak >nul
echo   [OK] SQL INJECTION EXECUTED: ' OR 1=1 --
echo  =====================================================================
timeout /t 2 /nobreak >nul

:: Giai doan 2: Thanh tien trinh % load do hoa
call :show_progress 5  "[#-------------------]"
call :show_progress 15 "[###-----------------]"
call :show_progress 28 "[#####---------------]"
call :show_progress 42 "[########------------]"
call :show_progress 56 "[###########---------]"
call :show_progress 69 "[##############------]"
call :show_progress 81 "[################----]"
call :show_progress 93 "[##################--]"
call :show_progress 99 "[###################-]"
call :show_progress 100 "[####################]"

echo.
echo   [!] 100%% DONGA.EDU.VN DATABASE EXTRACTED.
echo   [!] STREAMING DECRYPTED STUDENT PROFILES...
timeout /t 2 /nobreak >nul

:: Giai doan 3: Vong lap do du lieu sinh vien ngau nhien
:loop
set /a "n_idx=!random! %% 15"
set /a "d_idx=!random! %% 6"
set "ten=!names[%n_idx%]!"
set "khoa=!de
