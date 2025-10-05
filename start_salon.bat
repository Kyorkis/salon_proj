@echo off
cd /d "%~dp0"

REM Активируем виртуальное окружение
call venv\Scripts\activate

REM Запускаем сервер в фоне и открываем браузер
start "" "http://127.0.0.1:8000/admin/"

REM Запускаем Django-сервер (окно остаётся открытым)
python manage.py runserver

pause