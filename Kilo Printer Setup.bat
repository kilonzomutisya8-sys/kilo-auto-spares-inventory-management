@echo off
rem Kilo printer setup. Run once on each laptop that has a receipt printer.
rem It copies the KILO RECEIPT program to your user folder, starts it with Windows,
rem and lets the Print button in Kilo open it. It changes nothing else.
setlocal
title Kilo printer setup
set "WANT=706e6d01c8f1dbe1a88de11c58fe8b523b6189d7bfd4b3b52a7ec4313c20da87"
set "DEST=%LOCALAPPDATA%\KiloReceipt"
set "APP=%DEST%\KiloReceipt.exe"
set "SRC="
echo.
echo   Setting up the receipt printer. Please wait...
if exist "%APP%" call :check "%APP%"
if defined SRC goto ready
for %%D in ("%~dp0." "%USERPROFILE%\Downloads" "%USERPROFILE%\Desktop" "%USERPROFILE%\Documents" "%OneDrive%\Desktop" "%OneDrive%\Documents") do call :look "%%~D"
if not defined SRC goto missing
if not exist "%DEST%" mkdir "%DEST%"
copy /y "%SRC%" "%APP%" >nul
if errorlevel 1 goto failed
rem Same program you already use (checked above), so Windows need not ask every morning
powershell -NoProfile -Command "Unblock-File -LiteralPath $env:APP" >nul 2>nul
:ready
>"%DEST%\start.cmd" echo @start "Kilo receipt printer" /min "%%~dp0KiloReceipt.exe"
if not exist "%DEST%\start.cmd" goto failed
reg add "HKCU\Software\Classes\kiloreceipt" /ve /d "URL:Kilo receipt printer" /f >nul || goto failed
reg add "HKCU\Software\Classes\kiloreceipt" /v "URL Protocol" /d "" /f >nul || goto failed
reg add "HKCU\Software\Classes\kiloreceipt\shell\open\command" /ve /d "\"%DEST%\start.cmd\"" /f >nul || goto failed
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "KiloReceipt" /d "\"%DEST%\start.cmd\"" /f >nul || goto failed
call "%DEST%\start.cmd"
echo.
echo   DONE. Go back to Kilo and press Print.
echo.
pause
exit /b 0

:look
if defined SRC exit /b
if not exist "%~1\" exit /b
for /f "delims=" %%F in ('dir /s /b /a-d "%~1\*KILO*RECEIPT*.exe" 2^>nul') do if not defined SRC call :check "%%~fF"
exit /b

:check
certutil -hashfile "%~1" SHA256 2>nul | findstr /i "%WANT%" >nul && set "SRC=%~1"
exit /b

:missing
echo.
echo   I could not find KILO_RECEIPT_ESC_POS_6.exe on this laptop.
echo   Put it in the same folder as this file, then open this file again.
echo.
pause
exit /b 1

:failed
echo.
echo   It did not finish. Take a photo of this window and send it.
echo.
pause
exit /b 1
