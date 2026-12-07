@echo off
chcp 65001 >nul
cd /d "%~dp0"

where pythonw >nul 2>nul
if not errorlevel 1 (
    start "" pythonw "xuexitong_autotype.py"
    exit /b 0
)

where python >nul 2>nul
if not errorlevel 1 (
    python "xuexitong_autotype.py"
    if errorlevel 1 pause
    exit /b 0
)

echo [错误] 没有找到 Python。
echo 请先安装 Python 3.8 或更高版本，安装时勾选 "Add python.exe to PATH"。
echo 下载地址: https://www.python.org/downloads/
pause
exit /b 1
