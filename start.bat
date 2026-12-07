@echo off
chcp 65001 >nul
title Telegram в цифрах
cd /d "%~dp0"
echo.
echo   Telegram в цифрах
echo   ------------------
echo   Открываю статистику в браузере...
echo   Перетащи туда result.json из экспорта Telegram Desktop.
echo   Файл никуда не отправляется: всё считается у тебя на компьютере.
echo.
if not exist "%~dp0index.html" (
  echo   Не найден index.html. Распакуй архив целиком и запусти start.bat из папки.
  pause
  exit /b 1
)
start "" "%~dp0index.html"
timeout /t 4 >nul
