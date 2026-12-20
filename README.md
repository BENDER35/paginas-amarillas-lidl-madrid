# Páginas Amarillas de los Lidl de Madrid

Buscador local de **datos de contacto y personas de referencia** de los Lidl de **Madrid** (Comunidad de Madrid): 97 tiendas con dirección y horario oficiales (46 en la ciudad de Madrid y 51 en otros municipios) más 5 servicios centrales —atención al cliente, buscador oficial, empleo, sede central y sala de prensa— = **102 contactos**.

- 🇪🇸 Español: `README.md` · 🇬🇧 English: `README.en.md` · 🇪🇺 Euskara: `README.eu.md` · 🇦🇸 Bable/Asturianu: `README.ast.md`
- 📖 Guía didáctica en los 4 idiomas: `docs/GUIA_DIDACTICA_ES.md`, `docs/GUIA_DIDACTICA_EN.md`, `docs/GUIA_DIDACTICA_EU.md`, `docs/GUIA_DIDACTICA_AST.md`

## Aviso importante sobre «personas de referencia»

Lidl **no publica** el teléfono directo de cada tienda ni nombres personales de encargados/as de tienda. Por eso este programa **no inventa** nombres ni teléfonos de tienda: en el campo `personaReferencia` indica el cargo de referencia («Encargado/a de tienda — consultar en la propia tienda o en el teléfono central **900 958 311**») y cualquier persona puede añadir un nombre **público y verificado** editando `datos/datos.json` (ver la guía). Prevalece siempre la web oficial: <https://www.lidl.es/s/es-ES/tiendas/>

Fuentes (consultadas el 13-12-2026): buscador oficial de tiendas de Lidl y aviso legal oficial (LIDL SUPERMERCADOS, S.A.U., C/ Beat Oriol, s/n, Pol. Ind. La Granja, 08110 Montcada i Reixac (Barcelona); tel. 900 958 311).

## Versiones

| Plataforma | Lenguaje | Cómo compilar |
|---|---|---|
| 🐧 Linux | Java (JDK 17+, sin dependencias) | `bash java/build-linux.sh` |
| 🪟 Windows | .NET 8 (`dotnet publish`) | `dotnet\publish\PaginasAmarillasLidlMadrid.exe` — ver `dotnet/README-WINDOWS.md` y `dotnet/build-windows.bat` |

Ambas versiones comparten `datos/datos.json`, buscan sin distinguir acentos ni mayúsculas y traen una copia incrustada de emergencia si no encuentran el archivo.

## Uso rápido

**Linux (Java):**

```bash
bash java/build-linux.sh
./java/paginas-amarillas-lidl-madrid --buscar mostoles
./java/paginas-amarillas-lidl-madrid --provincia alcorcon
./java/paginas-amarillas-lidl-madrid                        # modo interactivo
./java/paginas-amarillas-lidl-madrid --probar               # autoprueba
```

**Windows (.NET):**

```bat
dotnet\build-windows.bat
dotnet\publish\PaginasAmarillasLidlMadrid.exe --buscar leganes
dotnet\publish\PaginasAmarillasLidlMadrid.exe --listar --json
```

Comandos: `--listar`, `--buscar <texto>`, `--area <texto>`, `--cargo <texto>`, `--provincia <texto>` (`--grupo` es igual), `--id <id>`, `--probar`, `--help`, y `--json` para salida JSON. Sin argumentos entra en modo interactivo (`buscar alcorcon`, `listar`, `salir`…).

Ejemplos: `--buscar mostoles` · `--buscar alcorcon` (sin acento vale) · `--area madrid` (97 tiendas) · `--provincia madrid` (46 de la capital).

## Pruebas

```bash
bash scripts/probar.sh        # Java + .NET: autoprueba, interactivo, JSON válido
```

Las autopruebas (`--probar`, 11 comprobaciones en cada versión) verifican Móstoles/Alcorcón/Leganés sin acento, la sede central buscando `montcada`, el área Madrid, la persona de referencia de encargado/a y el teléfono central 900 958 311. Detalle en `RESULTADO_PRUEBAS.md`.

## Estructura

```
datos/datos.json          Los 102 contactos (editable; ver la guía)
java/                     Versión Linux (Java): PaginasAmarillasLidlMadrid.java + DatosEmergencia.java
dotnet/                   Versión Windows (.NET 8): Program.cs + DatosEmergencia.cs
docs/                     Guía didáctica ES / EN / EU / AST
scripts/                  probar.sh · mirror_sync.sh · crear-release-zip.sh
tools/generar_datos_emergencia.py   Regenera la copia incrustada desde datos.json
```

## Espejo GitHub ↔ GitLab

Repositorio principal en GitHub (`BENDER35/paginas-amarillas-lidl-madrid`) con espejo automático bidireccional en GitLab (`BENDER_5000/paginas-amarillas-lidl-madrid`): workflow `Mirror GitHub -> GitLab` + job `mirror-a-github` de `.gitlab-ci.yml` + job programado de reserva cada 15 min + `scripts/mirror_sync.sh` como rescate manual. Ver `VERIFICACION_MIRROR.md`.

## Release

```bash
bash scripts/crear-release-zip.sh v1.0.0 dist   # ZIP con Java (.jar) + Windows (.exe win-x64)
```

Licencia MIT — ver `LICENSE`.

<!-- email-linkedin-v1.1.0 -->
## Búsqueda por correo y LinkedIn (v1.1.0, 2026-12-13)

Todas las bases de datos de esta serie aceptan búsqueda por correo electrónico y por cuenta de LinkedIn. Herramienta común sin dependencias:

```bash
python3 buscar_contactos.py --email texto
python3 buscar_contactos.py --linkedin empresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

La columna `email_verificacion` indica el estado de cada correo (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) y la columna `linkedin` contiene la página corporativa verificada cuando existe. Detalle por repositorio: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.

---

## Versión para Linux de bajos recursos / equipos antiguos (release aparte)

Se publica una release separada **`v2026.12.20-lowres`** pensada para equipos con pocos recursos o hardware antiguo.

### Qué incluye (cuando aplica)
- `*-lowres-linux-x86_64.zip` / `.tar.gz`: paquete portable para Linux (incluye scripts `.py`/`.sh`, `.jar` Java si existe, y datos). Funciona en PCs antiguos con Linux 32/64-bit y pocos recursos.
- `*_lowres_amd64.deb`: paquete Debian/Ubuntu (amd64) que instala el contenido en `/opt/<app>/` y un lanzador en `/usr/local/bin/`.
- Para repos con Java: se incluye JAR ejecutable (`java -jar ...`) compatible con JRE 8+ (apto para equipos antiguos).
- Para repos con Python: script ejecutable con Python 3 (sin dependencias pesadas).
- Para repos con .NET: se incluye código fuente y se recomienda la build framework-dependent para bajo consumo; binarios self-contained solo en arquitecturas soportadas.

### Recomendaciones para equipos antiguos / bajos recursos
- Linux: usar el `.deb` o el `.tar.gz` portable. Preferir el JAR/script (mínimo consumo de RAM).
- Windows antiguo: usar el `.jar` con JRE 8+ o el `.exe` si se incluye.
- Evitar ejecutar varias búsquedas en paralelo; usar `--help` para opciones de límite.
- No requiere GPU ni servicios en segundo plano.
