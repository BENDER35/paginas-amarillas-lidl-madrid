@echo off
REM ============================================================
REM  Paginas Amarillas de los Lidl de Madrid (Windows / .NET)
REM  Compila la version .NET 8. Requiere el SDK de .NET 8 o superior:
REM  https://dotnet.microsoft.com/es-es/download/dotnet/8.0
REM ============================================================
cd /d "%~dp0"
echo Compilando PaginasAmarillasLidlMadrid (.NET 8, Release)...
dotnet publish PaginasAmarillasLidlMadrid\PaginasAmarillasLidlMadrid.csproj -c Release -o publish
if errorlevel 1 (
  echo.
  echo ERROR: la compilacion fallo. Revise que tiene instalado el SDK de .NET 8+.
  pause
  exit /b 1
)
echo.
echo Compilado correctamente.
echo Ejecutable:  publish\PaginasAmarillasLidlMadrid.exe
echo Prueba rapida:
echo   publish\PaginasAmarillasLidlMadrid.exe --buscar mostoles
echo.
pause
