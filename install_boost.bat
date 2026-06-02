@echo off
echo Установка Boost через vcpkg (один раз)...
if not exist "%USERPROFILE%\vcpkg\vcpkg.exe" (
  git clone https://github.com/microsoft/vcpkg.git "%USERPROFILE%\vcpkg"
  call "%USERPROFILE%\vcpkg\bootstrap-vcpkg.bat" -disableMetrics
)
"%USERPROFILE%\vcpkg\vcpkg.exe" install boost-asio boost-system --triplet x64-windows
"%USERPROFILE%\vcpkg\vcpkg.exe" integrate install
echo Готово. Откройте DroneMessaging.sln и соберите Release x64.
pause
