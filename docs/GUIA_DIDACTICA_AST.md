# Guía didáctica — Páxines marielles de los Lidl de Madrid

## 1. ¿Qué vas aprender?

- Buscar tiendes Lidl de la Comunidá de Madrid por conceyu, direición o pallabra clave, ensin esmolecete pelos acentos.
- Entender qué datos son **públicos** (direición, horariu, teléfonu central 900 958 311) y cuáles **nun s'inventen** (nome personal del encargáu/a, teléfonu direutu de tienda), porque Lidl nun los publica.
- Compilar y executar el mesmu programa en dos teunoloxíes: **Java en Linux** y **.NET en Windows**.
- Editar `datos/datos.json` pa añader una persona de referencia **pública y verificada**, y rexenerar la copia incrustada.
- Executar les autopruebes (`--probar` y `scripts/probar.sh`) y entender los resultaos.

## 2. Conceptos previos (en 1 minutu)

- **Directoriu / páxines marielles**: llista de contautos con nome, tipu, direición, web y notes.
- **JSON** (`datos/datos.json`): testu estructuráu que llee'l programa. Ca contautu ye un oxetu `{ "id": ..., "nombre": ..., "personaReferencia": ..., ... }`.
- **Persona de referencia**: nuna tienda Lidl ye l'encargáu/a de tienda. Como Lidl nun publica'l so nome, el programa amuesa'l cargu y el teléfonu central. Nunca escribas datos privaos nin inventaos.
- **Autopruéba (`--probar`)**: 11 comprobaciones automátiques (busques con y ensin acentu, área Madrid, teléfonu central…). Si dalguna falla, el programa sale con códigu ≠ 0.

## 3. Pasu a pasu — Linux (Java)

```bash
cd paginas-amarillas-lidl-madrid-v1.0.0
bash java/build-linux.sh                                   # compila (Java)
./java/paginas-amarillas-lidl-madrid --buscar mostoles     # 3 tiendes de Móstoles
./java/paginas-amarillas-lidl-madrid --buscar alcorcon     # ensin acentu: ¡funciona!
./java/paginas-amarillas-lidl-madrid --provincia madrid    # 46 de la capital
./java/paginas-amarillas-lidl-madrid --area madrid         # 97 de la Comunidá
./java/paginas-amarillas-lidl-madrid --probar              # autopruéba
./java/paginas-amarillas-lidl-madrid                       # mou interactivu
```

En mou interactivu escribe `buscar leganes`, `listar`, `area madrid` o `salir`. Añade `--json` pa obtener la respuesta en JSON (útil pa coneutar con otros programes).

## 4. Pasu a pasu — Windows (.NET 8)

```bat
cd paginas-amarillas-lidl-madrid-v1.0.0\dotnet
build-windows.bat
publish\PaginasAmarillasLidlMadrid.exe --buscar leganes
publish\PaginasAmarillasLidlMadrid.exe --listar --json
publish\PaginasAmarillasLidlMadrid.exe --probar
```

Requisitos: SDK de .NET 8 o superior. El proyeutu usa `RollForward=LatestMajor`, asina que tamién funciona con runtimes posteriores (p. ex. .NET 10).

## 5. Añader o correxir una persona de referencia

1. Abri `datos/datos.json` y localiza'l contautu pol so `id` (p. ex. `lidl-es05030`).
2. Cambia **solo** datos públicos y verificaos de la ficha oficial de la tienda. En `personaReferencia` calten, si nun hai nome públicu, la fórmula «Encargáu/a de tienda — … 900 958 311».
3. Valida'l JSON (un error de comes rompe el ficheru): `python3 -m json.tool datos/datos.json > /dev/null`.
4. Rexenera la copia incrustada: `python3 tools/generar_datos_emergencia.py`.
5. Vuelve probar: `bash scripts/probar.sh`.

## 6. Exercicios propuestos

1. Busca'l to conceyu con `--provincia <el-to-conceyu>` (ensin acentu si lo tien). ¿Cuántes tiendes hai?
2. Busca con `--buscar encargado`: toles tiendes amuesen la so persona de referencia por cargu.
3. Compara `--area madrid` (97) con `--provincia madrid` (46). ¿Qué diferencia hai?
4. Exporta `--listar --json` a un ficheru y ábrelo con un editor de JSON. Alcuentra un `personaReferencia`.
5. (Avanzao) Sigue una busca nel códigu: `buscar(...)` normaliza los acentos (NFD) y exixe que tolos tokens apaezan nel testu del contautu.

## 7. Resolución de problemes

| Síntoma | Causa probable | Solución |
|---|---|---|
| «Ensin resultaos» | Pallabra nun presente en dengún campu | Prueba col conceyu o con `--listar` |
| Nun atopa'l `datos.json` | Executes dende otra carpeta | Usa la variable `PAGINAS_LIDL_MADRID_JSON=ruta/datos.json` (el programa usará la copia incrustada) |
| Error `javac` | JDK mui antiguu | Instala JDK 17+ (`java -version`) |
| Error `dotnet` | Ensin SDK de .NET 8 | Instálalu dende <https://dotnet.microsoft.com/download/dotnet/8.0> |
| JSON inválidu tres editar | Coma o comina de más | `python3 -m json.tool datos/datos.json` señala la llinia |

## 8. Resume de comandos

`--listar` · `--buscar <testu>` · `--area <testu>` · `--cargo <testu>` · `--provincia <testu>` · `--id <id>` · `--probar` · `--help` · `--json`
