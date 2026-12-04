@echo off
setlocal
title SmartPass 360
echo.
echo ========================================
echo   SmartPass 360 - Inicio para Windows
echo ========================================
echo.

if not exist .env (
  copy .env.example .env >nul
  echo Se creo el archivo .env.
  echo Abre .env, pega tu MONGO_URI y vuelve a ejecutar este archivo.
  pause
  exit /b 1
)

set "VENV_DIR=.venv"
if exist ".venv\Scripts\python.exe" goto env_ready
if exist ".venv" set "VENV_DIR=.venv_windows"

if not exist "%VENV_DIR%\Scripts\python.exe" (
  echo Creando entorno virtual...
  py -m venv "%VENV_DIR%"
  if errorlevel 1 (
    echo No fue posible crear el entorno virtual. Instala Python 3 y habilita el comando py.
    pause
    exit /b 1
  )
)

:env_ready
echo Instalando o verificando dependencias...
"%VENV_DIR%\Scripts\python.exe" -m pip install -r requirements.txt
if errorlevel 1 (
  echo No fue posible instalar las dependencias.
  pause
  exit /b 1
)

echo.
echo Abre en el navegador: http://127.0.0.1:5000
echo Para detener la aplicacion usa Ctrl + C.
echo.
"%VENV_DIR%\Scripts\python.exe" app.py
pause