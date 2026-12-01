@echo off
title CRSS Web - System Launcher
echo ========================================================
echo       SPAS Course Registration & Scheduling System
echo                    (CRSS Web 1.0.0)
echo ========================================================
echo.

cd /d "%~dp0"

echo [1/3] Checking if system is already running on port 8082...
netstat -ano | findstr :8082 | findstr LISTENING >nul
if %errorlevel% equ 0 (
    echo [INFO] System is already running!
    goto open_browser
)

echo [2/3] Checking for executable JAR...
if not exist "target\crss-web-1.0.0.jar" (
    echo [INFO] JAR not found. Building project with Maven wrapper...
    call .\mvnw.cmd clean package -DskipTests
    if not exist "target\crss-web-1.0.0.jar" (
        echo [ERROR] Build failed. Please ensure Java 17+ is installed.
        pause
        exit /b 1
    )
)

echo [3/3] Starting CRSS Web Server in background...
start "CRSS-Web-Server" /min java -jar .\target\crss-web-1.0.0.jar

echo Waiting for server to initialize on http://localhost:8082...
:wait_loop
timeout /t 2 /nobreak >nul
netstat -ano | findstr :8082 | findstr LISTENING >nul
if %errorlevel% neq 0 (
    echo Still starting... please wait...
    goto wait_loop
)

:open_browser
echo [SUCCESS] System is live at http://localhost:8082
echo Opening default web browser...
start http://localhost:8082

echo.
echo ========================================================
echo System is running!
echo URL: http://localhost:8082
echo Demo Accounts:
echo   - Student:     STU001 / stu123
echo   - Lecturer:    LEC001 / lec123
echo   - CoD (Admin): COD001 / cod123
echo   - Time Tabler: TT001  / tt123
echo ========================================================
echo (You can close this window now)
timeout /t 5
