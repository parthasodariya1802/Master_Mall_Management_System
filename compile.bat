@echo off
echo Compiling Mall Management System...
if not exist bin mkdir bin
javac -cp "lib/mysql-connector-j-9.6.0.jar" -d bin src/com/mall/management/**/*.java
if %errorlevel% == 0 (
    echo Compilation successful!
    echo.
    echo To run the application, use:
    echo java -cp "bin;lib/mysql-connector-j-9.6.0.jar" com.mall.management.Main
) else (
    echo Compilation failed!
)
pause
