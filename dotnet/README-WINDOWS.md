# Windows (.NET 8) — Páginas Amarillas de los Lidl de Madrid

## Requisitos

- Windows 10/11 (o superior)
- SDK de .NET 8 o superior: <https://dotnet.microsoft.com/es-es/download/dotnet/8.0>
  - El proyecto usa `<RollForward>LatestMajor</RollForward>`: con un runtime posterior a .NET 8 (p. ej. .NET 10) también funciona sin reinstalar.

## Compilar

```bat
build-windows.bat
```

Eso ejecuta `dotnet publish PaginasAmarillasLidlMadrid\PaginasAmarillasLidlMadrid.csproj -c Release -o publish` y deja el ejecutable en `publish\PaginasAmarillasLidlMadrid.exe` (requiere runtime .NET 8+ en el destino; no es autónomo/self-contained).

## Uso

```bat
publish\PaginasAmarillasLidlMadrid.exe --buscar mostoles
publish\PaginasAmarillasLidlMadrid.exe --buscar alcorcon
publish\PaginasAmarillasLidlMadrid.exe --provincia madrid
publish\PaginasAmarillasLidlMadrid.exe --area madrid
publish\PaginasAmarillasLidlMadrid.exe --listar --json
publish\PaginasAmarillasLidlMadrid.exe --probar
publish\PaginasAmarillasLidlMadrid.exe                  (modo interactivo)
```

Sin `..\datos\datos.json` el programa usa los datos incrustados de emergencia (`DatosEmergencia.cs`); la ruta se puede forzar con la variable `PAGINAS_LIDL_MADRID_JSON`.

Versión sin consola gráfica: es una aplicación de consola, pensada para terminal (cmd/PowerShell) y para usar con `--json` desde otros programas.
