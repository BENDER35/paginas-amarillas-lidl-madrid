# Páxines marielles de los Lidl de Madrid

Ferramienta llocal de busca de **datos de contautu y persones de referencia** de les tiendes Lidl de **Madrid** (Comunidá de Madrid): 97 tiendes con direiciones y horarios oficiales (46 na ciudá de Madrid y 51 n'otros conceyos) más 5 servicios centrales —atención al cliente, buscador oficial de tiendes, emplegu, sede central y sala de prensa— = **102 contautos**.

- 🇪🇸 Español: `README.md` · 🇬🇧 English: `README.en.md` · 🇪🇺 Euskara: `README.eu.md` · 🇦🇸 Bable/Asturianu: `README.ast.md`
- 📖 Guía didáctica nes 4 llingües: `docs/GUIA_DIDACTICA_ES.md`, `docs/GUIA_DIDACTICA_EN.md`, `docs/GUIA_DIDACTICA_EU.md`, `docs/GUIA_DIDACTICA_AST.md`

## Avisu importante sobre les «persones de referencia»

Lidl **nun publica** el teléfonu direutu de ca tienda nin nomes personales d'encargados/as de tienda. Por eso esti programa **nun inventa** nomes nin teléfonos de tienda: nel campu `personaReferencia` indícase'l cargu de referencia («Encargáu/a de tienda — consultar na propia tienda o nel teléfonu central **900 958 311**»), y cualquiera puede añader un nome **públicu y verificáu** editando `datos/datos.json` (ver la guía). Prevalez siempre la web oficial: <https://www.lidl.es/s/es-ES/tiendas/>

Fonts (consultaes el 13-12-2026): buscador oficial de tiendes de Lidl y avisu llegal oficial (LIDL SUPERMERCADOS, S.A.U., C/ Beat Oriol, s/n, Pol. Ind. La Granja, 08110 Montcada i Reixac (Barcelona); tel. 900 958 311).

## Versiones

| Plataforma | Llinguaxe | Cómo compilar |
|---|---|---|
| 🐧 Linux | Java (JDK 17+, ensin dependencies) | `bash java/build-linux.sh` |
| 🪟 Windows | .NET 8 (`dotnet publish`) | `dotnet\publish\PaginasAmarillasLidlMadrid.exe` — ver `dotnet/README-WINDOWS.md` y `dotnet/build-windows.bat` |

Dambes versiones comparten `datos/datos.json`, busquen ensin estremar acentos nin mayúscules y traen una copia incrustada d'emerxencia si nun atopen el ficheru.

## Uso rápidu

**Linux (Java):**

```bash
bash java/build-linux.sh
./java/paginas-amarillas-lidl-madrid --buscar mostoles
./java/paginas-amarillas-lidl-madrid --provincia alcorcon
./java/paginas-amarillas-lidl-madrid                        # mou interactivu
./java/paginas-amarillas-lidl-madrid --probar               # autopruéba
```

**Windows (.NET):**

```bat
dotnet\build-windows.bat
dotnet\publish\PaginasAmarillasLidlMadrid.exe --buscar leganes
dotnet\publish\PaginasAmarillasLidlMadrid.exe --listar --json
```

Comandos: `--listar`, `--buscar <testu>`, `--area <testu>`, `--cargo <testu>`, `--provincia <testu>` (`--grupo` ye lo mesmo), `--id <id>`, `--probar`, `--help`, y `--json` pa la salida JSON. Ensin argumentos entra en mou interactivu (`buscar alcorcon`, `listar`, `salir`…).

Exemplos: `--buscar mostoles` · `--buscar alcorcon` (ensin acentu tamién val) · `--area madrid` (97 tiendes) · `--provincia madrid` (46 de la capital).

## Pruebes

```bash
bash scripts/probar.sh        # Java + .NET: autopruéba, mou interactivu, JSON válidu
```

Les autopruebes (`--probar`, 11 comprobaciones en ca versión) verifiquen Móstoles/Alcorcón/Leganés ensin acentu, la sede central buscando `montcada`, l'área Madrid, la persona de referencia d'encargáu/a y el teléfonu central 900 958 311. Detalle en `RESULTADO_PRUEBAS.md`.

## Estructura

```
datos/datos.json          Los 102 contautos (editable; ver la guía)
java/                     Versión Linux (Java): PaginasAmarillasLidlMadrid.java + DatosEmergencia.java
dotnet/                   Versión Windows (.NET 8): Program.cs + DatosEmergencia.cs
docs/                     Guía didáctica ES / EN / EU / AST
scripts/                  probar.sh · mirror_sync.sh · crear-release-zip.sh
tools/generar_datos_emergencia.py   Rexenera la copia incrustada dende datos.json
```

## Espeyu GitHub ↔ GitLab

Repositoriu principal en GitHub (`BENDER35/paginas-amarillas-lidl-madrid`) con espeyu automáticu bidireicional en GitLab (`BENDER_5000/paginas-amarillas-lidl-madrid`): workflow `Mirror GitHub -> GitLab` + job `mirror-a-github` de `.gitlab-ci.yml` + job programáu de reserva cada 15 minutos + `scripts/mirror_sync.sh` como rescate manual. Ver `VERIFICACION_MIRROR.md`.

## Release

```bash
bash scripts/crear-release-zip.sh v1.0.0 dist   # ZIP con Java (.jar) + Windows (.exe win-x64)
```

Llicencia MIT — ver `LICENSE`.

<!-- email-linkedin-v1.1.0 -->
## Busca por corréu electrónicu y LinkedIn (v1.1.0, 2026-12-13)

Toles les bases de datos d'esta serie acepten busca por corréu electrónicu y por cuenta de LinkedIn. Ferramienta común ensin dependencies:

```bash
python3 buscar_contactos.py --email testu
python3 buscar_contactos.py --linkedin empresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

La columna `email_verificacion` amuesa l'estáu de cada corréu (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) y la columna `linkedin` contién la páxina corporativa verificada cuando esiste. Detalle por repositoriu: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.
