@echo off
cd /d "%~dp0"

REM Заголовок
echo ===============================
echo 🚀 Push to GitHub: Salon App
echo ===============================

REM Добавляем все изменения
echo.
echo 🔹 Добавляем изменения...
git add .

REM Спрашиваем сообщение коммита
set /p COMMIT_MSG="📝 Введите сообщение коммита (Enter для 'Update salon app'): "

REM Если ничего не ввели — используем сообщение по умолчанию
if "%COMMIT_MSG%"=="" set COMMIT_MSG=Update salon app

REM Делаем коммит
echo.
echo 🔹 Делаем коммит: "%COMMIT_MSG%"
git commit -m "%COMMIT_MSG%"

REM Пушим в origin/main
echo.
echo 🔹 Отправляем в GitHub...
git push origin main

REM Показываем статус
echo.
echo ✅ Готово! Изменения отправлены.
echo.
pause