@echo off
cd /d "%~dp0"
echo Starting Spring Boot...
echo Open in browser: http://localhost:8080/
REM Open browser shortly after JVM starts (Tomcat needs a few seconds)
start "" cmd /c "ping -n 10 127.0.0.1 >nul & start http://localhost:8080/"
call mvnw.cmd spring-boot:run
exit /b %ERRORLEVEL%
