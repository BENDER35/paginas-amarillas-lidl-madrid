# Yellow Pages of Lidl Stores in Madrid

Local search tool for **contact details and reference persons** of Lidl stores in **Madrid** (Community of Madrid): 97 stores with official addresses and opening hours (46 in the city of Madrid and 51 in other municipalities) plus 5 central services —customer service, official store finder, jobs, head office and press room— = **102 contacts**.

- 🇪🇸 Español: `README.md` · 🇬🇧 English: `README.en.md` · 🇪🇺 Euskara: `README.eu.md` · 🇦🇸 Bable/Asturianu: `README.ast.md`
- 📖 Teaching guide in the 4 languages: `docs/GUIA_DIDACTICA_ES.md`, `docs/GUIA_DIDACTICA_EN.md`, `docs/GUIA_DIDACTICA_EU.md`, `docs/GUIA_DIDACTICA_AST.md`

## Important note about “reference persons”

Lidl does **not publish** a direct phone number for each store or personal names of store managers. This program therefore does **not invent** names or store phone numbers: the `personaReferencia` field states the reference role (“Store manager — ask in the store itself or call the central number **900 958 311**”), and anyone may add a **public, verified** name by editing `datos/datos.json` (see guide). The official website always prevails: <https://www.lidl.es/s/es-ES/tiendas/>

Sources (checked on 13-12-2026): Lidl's official store finder and official legal notice (LIDL SUPERMERCADOS, S.A.U., C/ Beat Oriol, s/n, Pol. Ind. La Granja, 08110 Montcada i Reixac (Barcelona); tel. 900 958 311).

## Versions

| Platform | Language | How to build |
|---|---|---|
| 🐧 Linux | Java (JDK 17+, no dependencies) | `bash java/build-linux.sh` |
| 🪟 Windows | .NET 8 (`dotnet publish`) | `dotnet\publish\PaginasAmarillasLidlMadrid.exe` — see `dotnet/README-WINDOWS.md` and `dotnet/build-windows.bat` |

Both versions share `datos/datos.json`, search case- and accent-insensitively, and include an embedded emergency copy if the file is not found.

## Quick start

**Linux (Java):**

```bash
bash java/build-linux.sh
./java/paginas-amarillas-lidl-madrid --buscar mostoles
./java/paginas-amarillas-lidl-madrid --provincia alcorcon
./java/paginas-amarillas-lidl-madrid                        # interactive mode
./java/paginas-amarillas-lidl-madrid --probar               # self-test
```

**Windows (.NET):**

```bat
dotnet\build-windows.bat
dotnet\publish\PaginasAmarillasLidlMadrid.exe --buscar leganes
dotnet\publish\PaginasAmarillasLidlMadrid.exe --listar --json
```

Commands: `--listar`, `--buscar <text>`, `--area <text>`, `--cargo <text>`, `--provincia <text>` (`--grupo` is the same), `--id <id>`, `--probar`, `--help`, and `--json` for JSON output. With no arguments it enters interactive mode (`buscar alcorcon`, `listar`, `salir`…).

Examples: `--buscar mostoles` · `--buscar alcorcon` (no accent needed) · `--area madrid` (97 stores) · `--provincia madrid` (46 in the capital).

## Tests

```bash
bash scripts/probar.sh        # Java + .NET: self-test, interactive mode, valid JSON
```

The self-tests (`--probar`, 11 checks in each version) verify Móstoles/Alcorcón/Leganés without accents, the head office via `montcada`, the Madrid area, the store-manager reference person and the central number 900 958 311. Details in `RESULTADO_PRUEBAS.md`.

## Layout

```
datos/datos.json          The 102 contacts (editable; see the guide)
java/                     Linux version (Java): PaginasAmarillasLidlMadrid.java + DatosEmergencia.java
dotnet/                   Windows version (.NET 8): Program.cs + DatosEmergencia.cs
docs/                     Teaching guide ES / EN / EU / AST
scripts/                  probar.sh · mirror_sync.sh · crear-release-zip.sh
tools/generar_datos_emergencia.py   Regenerates the embedded copy from datos.json
```

## GitHub ↔ GitLab mirror

Main repository on GitHub (`BENDER35/paginas-amarillas-lidl-madrid`) with an automatic bidirectional mirror on GitLab (`BENDER_5000/paginas-amarillas-lidl-madrid`): `Mirror GitHub -> GitLab` workflow + `mirror-a-github` job in `.gitlab-ci.yml` + backup scheduled job every 15 min + `scripts/mirror_sync.sh` as a manual fallback. See `VERIFICACION_MIRROR.md`.

## Release

```bash
bash scripts/crear-release-zip.sh v1.0.0 dist   # ZIP with Java (.jar) + Windows (.exe win-x64)
```

MIT Licence — see `LICENSE`.

<!-- email-linkedin-v1.1.0 -->
## Search by email and LinkedIn (v1.1.0, 2026-12-13)

Every database in this series supports searching by email address and by LinkedIn account. Common dependency-free tool:

```bash
python3 buscar_contactos.py --email text
python3 buscar_contactos.py --linkedin company
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

The `email_verificacion` column shows each email's status (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) and the `linkedin` column holds the verified corporate page when one exists. Per-repository detail: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.
