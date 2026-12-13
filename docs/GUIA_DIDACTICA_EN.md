# Teaching guide — Yellow Pages of Lidl Stores in Madrid

## 1. What you will learn

- Search Lidl stores in the Community of Madrid by town, address or keyword, without worrying about accents.
- Understand which data are **public** (address, opening hours, central number 900 958 311) and which must **not be invented** (store manager's personal name, direct store phone), because Lidl does not publish them.
- Build and run the same program in two technologies: **Java on Linux** and **.NET on Windows**.
- Edit `datos/datos.json` to add a **public, verified** reference person, and regenerate the embedded copy.
- Run the self-tests (`--probar` and `scripts/probar.sh`) and understand their results.

## 2. Key concepts (in 1 minute)

- **Directory / yellow pages**: list of contacts with name, type, address, website and notes.
- **JSON** (`datos/datos.json`): structured text read by the program. Each contact is an object `{ "id": ..., "nombre": ..., "personaReferencia": ..., ... }`.
- **Reference person**: in a Lidl store it is the store manager. Since Lidl does not publish their name, the program shows the role and the central number. Never write private or invented data.
- **Self-test (`--probar`)**: 11 automatic checks (accented and unaccented searches, Madrid area, central number…). If any fails, the program exits with code ≠ 0.

## 3. Step by step — Linux (Java)

```bash
cd paginas-amarillas-lidl-madrid-v1.0.0
bash java/build-linux.sh                                   # compiles (Java)
./java/paginas-amarillas-lidl-madrid --buscar mostoles     # 3 stores in Móstoles
./java/paginas-amarillas-lidl-madrid --buscar alcorcon     # no accent: it works!
./java/paginas-amarillas-lidl-madrid --provincia madrid    # 46 in the capital
./java/paginas-amarillas-lidl-madrid --area madrid         # 97 in the Community
./java/paginas-amarillas-lidl-madrid --probar              # self-test
./java/paginas-amarillas-lidl-madrid                       # interactive mode
```

In interactive mode type `buscar leganes`, `listar`, `area madrid` or `salir`. Add `--json` to get the answer as JSON (useful to connect with other programs).

## 4. Step by step — Windows (.NET 8)

```bat
cd paginas-amarillas-lidl-madrid-v1.0.0\dotnet
build-windows.bat
publish\PaginasAmarillasLidlMadrid.exe --buscar leganes
publish\PaginasAmarillasLidlMadrid.exe --listar --json
publish\PaginasAmarillasLidlMadrid.exe --probar
```

Requirements: .NET 8 SDK or newer. The project uses `RollForward=LatestMajor`, so it also runs on newer runtimes (e.g. .NET 10).

## 5. Adding or fixing a reference person

1. Open `datos/datos.json` and find the contact by its `id` (e.g. `lidl-es05030`).
2. Change **only** public, verified data from the store's official page. In `personaReferencia`, if there is no public name, keep “Store manager — … 900 958 311”.
3. Validate the JSON (a stray comma breaks the file): `python3 -m json.tool datos/datos.json > /dev/null`.
4. Regenerate the embedded copy: `python3 tools/generar_datos_emergencia.py`.
5. Re-run tests: `bash scripts/probar.sh`.

## 6. Suggested exercises

1. Search your town with `--provincia <your-city>` (without accent if it has one). How many stores are there?
2. Search `--buscar encargado`: every store shows its reference person by role.
3. Compare `--area madrid` (97) with `--provincia madrid` (46). What is the difference?
4. Export `--listar --json` to a file and open it in a JSON editor. Find a `personaReferencia`.
5. (Advanced) Follow a search in the code: `buscar(...)` normalizes accents (NFD) and requires all tokens to appear in the contact's text.

## 7. Troubleshooting

| Symptom | Likely cause | Fix |
|---|---|---|
| “No results” | Word not present in any field | Try the town name or `--listar` |
| `datos.json` not found | Running from another folder | Use `PAGINAS_LIDL_MADRID_JSON=path/to/datos.json` (the embedded copy will be used) |
| `javac` error | Too-old JDK | Install JDK 17+ (`java -version`) |
| `dotnet` error | No .NET 8 SDK | Install from <https://dotnet.microsoft.com/download/dotnet/8.0> |
| Invalid JSON after editing | Extra comma or quote | `python3 -m json.tool datos/datos.json` reports the line |

## 8. Command summary

`--listar` · `--buscar <text>` · `--area <text>` · `--cargo <text>` · `--provincia <text>` · `--id <id>` · `--probar` · `--help` · `--json`
