call "C:\Program Files\Microsoft Visual Studio\2022\Enterprise\VC\Auxiliary\Build\vcvarsall.bat" x64
if errorlevel 1 exit /b 1
qmake
if errorlevel 1 exit /b 1
nmake
if errorlevel 1 exit /b 1
powershell scripts\bundle-windows.ps1 minikube-gui-windows minikube-gui.exe
if errorlevel 1 exit /b 1
