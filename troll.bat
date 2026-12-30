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
call :logo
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
set "khoa=!depts[%d_idx%]!"
set /a "id=100000 + !random! %% 999"
set /a "day=1 + !random! %% 28"
set /a "month=1 + !random! %% 12"
set /a "year=2002 + !random! %% 5"
set /a "gpa1=2 + !random! %% 2"
set /a "gpa2=10 + !random! %% 89"

echo [OK] IDSV:!id!  DOB:!day!/!month!/!year!  KHOA:!khoa!  GPA:!gpa1!.!gpa2!  HASH:0x!random!!random!
echo      ^> EMAIL: !ten!!id!@donga.edu.vn  STATUS: UPLOADED [UFO-SERVER]
goto loop

:logo
cls
echo.
echo   __  __ _____ ___    ____   ___  _____ _____ _   _   _    ____  _____
echo  / / / / ___// _ \  / ___/ / _ \/ ___//_  __/ \ / / / \  / __ \/ ___/
echo / /_/ / /__ / // /  \__ \ / // / /__   / /     V / / _ \/ /_/ / /__
echo \____/\___/ \___/  /____/ \___/\___/  /_/      V  /_/ \_\____/\___/
echo                        [ UFO SOFTWARE.COM ]
echo.
exit /b

:show_progress
call :logo
echo  =====================================================================
echo   [SQL] SELECT idsv, ho_ten, ngay_sinh, khoa, email FROM tbl_sinhvien;
echo   [!] DUMPING TO: ufo-software.com/db_dump/donga_!random!
echo   [!] FIELDS: [IDSV] [NGAY_SINH] [EMAIL: ten+idsv@donga.edu.vn] [KHOA]
echo.
echo   PROGRESS: %~2 %~1%%
echo  =====================================================================
ping -n 2 127.0.0.1 >nul
exit /b
