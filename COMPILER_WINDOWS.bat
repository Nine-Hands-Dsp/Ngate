@echo off
REM Ngate (NINE HANDS | DSP) - compilation locale Windows
REM Prerequis : Visual Studio 2022 (charge de travail "Developpement Desktop en C++"), CMake 3.22+, Git
REM Premiere compilation : JUCE 8.0.15 est telecharge automatiquement (connexion internet requise une fois)
REM Option : copie locale de JUCE -> set JUCE_DIR=C:\chemin\vers\JUCE avant de lancer ce fichier
cd /d "%~dp0"
if defined JUCE_DIR (
  cmake -S . -B build -G "Visual Studio 17 2022" -A x64 -DJUCE_DIR="%JUCE_DIR%"
) else (
  cmake -S . -B build -G "Visual Studio 17 2022" -A x64
)
if errorlevel 1 goto err
cmake --build build --config Release --target Ngate_VST3 --parallel
if errorlevel 1 goto err
echo.
echo Done : build\Ngate_artefacts\Release\VST3\Ngate.vst3
echo Copiez Ngate.vst3 dans C:\Program Files\Common Files\VST3 (ou votre dossier VST3)
pause
exit /b 0
:err
echo ECHEC de la compilation
pause
exit /b 1
