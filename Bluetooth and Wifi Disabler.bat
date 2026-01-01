@echo off
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo You need to run this as admin.
    pause
    exit
) else (
    goto :start
)
:start
echo 1. Disable WiFi
echo 2. Disable Bluetooth
echo 3. Enable WiFi
echo 4. Enable Bluetooth
set /p choice="Enter your choice: "
if "%choice%"=="1" (
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\vwififlt" /v "start" /t REG_DWORD /d "4" /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\WlanSvc" /v "start" /t REG_DWORD /d "4" /f
cls
echo Disabled Wifi
pause
exit
) else if "%choice%"=="2" (
Reg.exe Add "HKLM\SOFTWARE\Microsoft\PolicyManager\default\Connectivity\AllowBluetooth" /v "value" /t REG_DWORD /d 0 /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BluetoothUserService" /v "Start" /t REG_DWORD /d 4 /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BTAGService" /v "Start" /t REG_DWORD /d 4 /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BthA2dp" /v "Start" /t REG_DWORD /d 4 /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BthAvctpSvc" /v "Start" /t REG_DWORD /d 4 /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BthEnum" /v "Start" /t REG_DWORD /d 4 /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BthHFEnum" /v "Start" /t REG_DWORD /d 4 /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BthLEEnum" /v "Start" /t REG_DWORD /d 4 /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BthMini" /v "Start" /t REG_DWORD /d 4 /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BTHMODEM" /v "Start" /t REG_DWORD /d 4 /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BTHPORT" /v "Start" /t REG_DWORD /d 4 /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\bthserv" /v "Start" /t REG_DWORD /d 4 /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BTHUSB" /v "Start" /t REG_DWORD /d 4 /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\HidBth" /v "Start" /t REG_DWORD /d 4 /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\Microsoft_Bluetooth_AvrcpTransport" /v "Start" /t REG_DWORD /d 4 /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\RFCOMM" /v "Start" /t REG_DWORD /d 4 /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BthPan" /v "Start" /t REG_DWORD /d 4 /f
cls
echo Disabled Bluetooth
pause
exit
) else if "%choice%"=="3" (
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\vwififlt" /v "start" /t REG_DWORD /d "1" /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\WlanSvc" /v "start" /t REG_DWORD /d "2" /f
cls
echo Enabled WiFi
pause
exit
) else if "%choice%"=="4" (
Reg.exe Add "HKLM\SOFTWARE\Microsoft\PolicyManager\default\Connectivity\AllowBluetooth" /v "value" /t REG_DWORD /d 2 /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BluetoothUserService" /v "Start" /t REG_DWORD /d "3" /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BTAGService" /v "Start" /t REG_DWORD /d "3" /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BthA2dp" /v "Start" /t REG_DWORD /d "3" /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BthAvctpSvc" /v "Start" /t REG_DWORD /d "3" /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BthEnum" /v "Start" /t REG_DWORD /d "3" /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BthHFEnum" /v "Start" /t REG_DWORD /d "3" /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BthLEEnum" /v "Start" /t REG_DWORD /d "3" /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BthMini" /v "Start" /t REG_DWORD /d "3" /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BTHMODEM" /v "Start" /t REG_DWORD /d "3" /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BTHPORT" /v "Start" /t REG_DWORD /d "3" /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\bthserv" /v "Start" /t REG_DWORD /d "3" /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BTHUSB" /v "Start" /t REG_DWORD /d "3" /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\HidBth" /v "Start" /t REG_DWORD /d "3" /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\Microsoft_Bluetooth_AvrcpTransport" /v "Start" /t REG_DWORD /d "3" /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\RFCOMM" /v "Start" /t REG_DWORD /d "3" /f
Reg.exe Add "HKLM\SYSTEM\CurrentControlSet\Services\BthPan" /v "Start" /t REG_DWORD /d "3" /f
cls
echo Enabled Bluetooth
pause
exit
) else (
    echo Invalid choice.
    pause
    cls
    goto :start
)