@echo off
echo ========================================
echo Haramaya University School System
echo ========================================
echo.

REM Check if we're in the right directory
if not exist "src\Main.java" (
    echo ERROR: Main.java not found!
    echo Please run this script from the project root directory.
    echo Current directory: %CD%
    pause
    exit /b 1
)

echo ✅ Project files found
echo.

REM Show available options
echo Choose how to run the application:
echo.
echo 1. Simple Login (No FXML required) - RECOMMENDED
echo 2. Simple Launcher (Direct file loading)
echo 3. Main Application (Resource loading)
echo 4. Test FXML files first
echo 5. Test Login Controller
echo.
set /p choice="Enter your choice (1-5): "

echo.
echo Compiling Java files...
javac -cp "src" src\*.java src\controllers\*.java src\services\*.java src\models\*.java src\test\*.java 2>nul

if %choice%==1 (
    echo Running Simple Login...
    java -cp "src" SimpleLogin
) else if %choice%==2 (
    echo Running Simple Launcher...
    java -cp "src" SimpleLauncher
) else if %choice%==3 (
    echo Running Main Application...
    java -cp "src" Main
) else if %choice%==4 (
    echo Testing FXML files...
    java -cp "src" test.FXMLTest
    pause
) else if %choice%==5 (
    echo Testing Login Controller...
    java -cp "src" test.LoginControllerTest
    pause
) else (
    echo Invalid choice. Running Simple Login by default...
    java -cp "src" SimpleLogin
)

echo.
echo Application closed.
pause