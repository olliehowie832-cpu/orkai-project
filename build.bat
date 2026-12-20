@echo off
rem Builds vexium-client-<version>.jar with the bundled Gradle wrapper.
where gradlew.bat >nul 2>nul
if errorlevel 1 (
    echo gradlew.bat not found. Run "gradle wrapper" once, or open the project in the Orkai desktop app.
    exit /b 1
)
call gradlew.bat clean build
if errorlevel 1 (
    echo Build failed. See the output above.
    exit /b 1
)
echo.
echo Built: build\libs\vexium-client-*.jar