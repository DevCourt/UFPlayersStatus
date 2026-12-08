@echo off

cd /d "%~dp0"

echo Compiling UF Players...

javac --module-path "javafx\lib" --add-modules javafx.controls -cp "lib/*" -d out src\*.java

if errorlevel 1 (
    echo Compilation failed!
    pause
    exit /b 1
)

echo Copying CSS stylesheet...

copy /Y src\styles.css out\

echo Starting UF Players...

java --module-path "javafx\lib" --add-modules javafx.controls -cp "out;lib/*" launch

pause