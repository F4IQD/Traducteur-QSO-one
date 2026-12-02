@echo off
chcp 65001 >nul
cd /d "%~dp0"
title Creation de Traducteur QSO One.exe

if not exist "traducteur_qso_one.pyw" (
    echo Le fichier traducteur_qso_one.pyw doit etre dans le meme dossier que ce .bat
    pause
    exit /b 1
)
rem Icone : on reprend celle de l'ancien "Pont IA QSO One" si besoin
if not exist "traducteur_qso_one.ico" if exist "pont_qso_one.ico" copy /y "pont_qso_one.ico" "traducteur_qso_one.ico" >nul
if not exist "traducteur_qso_one.ico" (
    echo Le fichier traducteur_qso_one.ico ^(ou pont_qso_one.ico^) doit etre dans le meme dossier que ce .bat
    pause
    exit /b 1
)

set PY=py
where py >nul 2>nul || set PY=python

echo [1/2] Installation de PyInstaller...
rem Les autres modules (faster-whisper, etc.) sont deja installes par l'ancienne version : on n'y touche pas
rem (les mettre a jour forcait la compilation de "av", qui echoue sous Windows).
%PY% -m pip install --upgrade pyinstaller
if errorlevel 1 (
    echo Echec de l'installation de PyInstaller.
    pause
    exit /b 1
)

echo [2/2] Creation du programme (quelques minutes)...
%PY% -m PyInstaller --noconfirm --onefile --windowed ^
    --name "Traducteur QSO One" ^
    --icon "%~dp0traducteur_qso_one.ico" ^
    --distpath "%~dp0." ^
    --workpath "%TEMP%\traducteur_qso_build" ^
    --specpath "%TEMP%\traducteur_qso_build" ^
    --collect-all faster_whisper ^
    --collect-all ctranslate2 ^
    --collect-all edge_tts ^
    --collect-all speech_recognition ^
    --collect-data sounddevice ^
    --collect-data soundfile ^
    "%~dp0traducteur_qso_one.pyw"
if errorlevel 1 (
    echo La creation a echoue : copiez le message ci-dessus pour le corriger.
    pause
    exit /b 1
)

echo.
echo Termine : "Traducteur QSO One.exe" est dans ce dossier, avec le logo.
echo Vos anciens reglages (pont_config.json) et votre cle Gemini sont repris au 1er lancement.
pause
