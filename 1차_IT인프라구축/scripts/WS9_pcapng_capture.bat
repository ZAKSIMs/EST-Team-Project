@echo off
chcp 65001 >nul
cd /d "%~dp0"
set "DC=C:\Program Files\Wireshark\dumpcap.exe"
set "OUT=%~dp0이미지\Wireshark"
set "VM1=\Device\NPF_{B51C2765-6009-4506-86D1-C459726B474B}"
set "VM8=\Device\NPF_{3B8CEB93-4784-49FD-875C-5F34A69274C5}"
net session >nul 2>&1 || (echo [!] Right-click this file and choose "Run as administrator". & pause & exit /b)
if not exist "%DC%" (echo [!] dumpcap.exe not found: %DC% & pause & exit /b)

echo ==== [1/2] VMnet1 capture (30s): ARP / ICMP / HTTP / SSH ====
start "" /b "%DC%" -q -i "%VM1%" -a duration:30 -w "%OUT%\wonin_gihyeok_vmnet1.pcapng"
timeout /t 4 /nobreak >nul
arp -d *
ping -n 4 192.168.20.10
curl -s -o nul -w "HTTP %%{http_code}\n" http://192.168.20.10
ssh -o BatchMode=yes -o ConnectTimeout=5 onstage@192.168.20.10 "hostname"
echo waiting for capture to finish...
timeout /t 24 /nobreak >nul

echo ==== [2/2] VMnet8 capture (15s): NAT block ====
start "" /b "%DC%" -q -i "%VM8%" -a duration:15 -w "%OUT%\wonin_gihyeok_vmnet8.pcapng"
timeout /t 3 /nobreak >nul
curl -m 5 http://192.168.100.173
echo (timeout above is expected = blocked)
timeout /t 10 /nobreak >nul

echo.
echo ==== Done. Files: ====
dir /b "%OUT%\*.pcapng"
pause
