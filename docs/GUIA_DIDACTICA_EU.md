# Irakasteko gida — Madrilgo Lidl dendak, orrialde horiak

## 1. Zer ikasiko duzu?

- Madrilgo Erkidegoko Lidl dendak udalerri, helbide edo gako-hitz bidez bilatzea, azentuekin kezkatu gabe.
- Zein datu diren **publikoak** (helbidea, ordutegia, 900 958 311 zenbaki zentrala) eta zein **ez diren asmatu behar** (denda-kudeatzailearen izen pertsonala, dendaren telefono zuzena), Lidlek ez duelako argitaratzen.
- Programa bera bi teknologietan konpilatu eta exekutatzea: **Java Linuxen** eta **.NET Windowsean**.
- `datos/datos.json` editatzea erreferentziazko pertsona **publiko eta egiaztatu** bat gehitzeko, eta txertatutako kopia birsortzea.
- Autoprobak exekutatzea (`--probar` eta `scripts/probar.sh`) eta haien emaitzak ulertzea.

## 2. Funtsezko kontzeptuak (minutu 1ean)

- **Direktorioa / orrialde horiak**: izena, mota, helbidea, webgunea eta oharrak dituzten kontaktuen zerrenda.
- **JSON** (`datos/datos.json`): programak irakurtzen duen testu egituratua. Kontaktu bakoitza objektu bat da `{ "id": ..., "nombre": ..., "personaReferencia": ..., ... }`.
- **Erreferentziazko pertsona**: Lidl denda batean denda-kudeatzailea da. Lidlek bere izena argitaratzen ez duenez, programak kargua eta zenbaki zentrala erakusten ditu. Ez idatzi inoiz datu pribaturik ezta asmatuturik ere.
- **Autoproba (`--probar`)**: 11 egiaztapen automatiko (azentudun eta azentugabeko bilaketak, Madril eremua, zenbaki zentrala…). Bat huts egiten badu, programak ≠ 0 kodearekin amaitzen du.

## 3. Urratsak — Linux (Java)

```bash
cd paginas-amarillas-lidl-madrid-v1.0.0
bash java/build-linux.sh                                   # konpilatzen du (Java)
./java/paginas-amarillas-lidl-madrid --buscar mostoles     # Móstoleseko 3 denda
./java/paginas-amarillas-lidl-madrid --buscar alcorcon     # azenturik gabe: funtzionatzen du!
./java/paginas-amarillas-lidl-madrid --provincia madrid    # 46 hiriburuan
./java/paginas-amarillas-lidl-madrid --area madrid         # 97 Erkidegoan
./java/paginas-amarillas-lidl-madrid --probar              # autoproba
./java/paginas-amarillas-lidl-madrid                       # modu interaktiboa
```

Modu interaktiboan idatzi `buscar leganes`, `listar`, `area madrid` edo `salir`. Gehitu `--json` erantzuna JSON gisa lortzeko (beste programekin konektatzeko erabilgarria).

## 4. Urratsak — Windows (.NET 8)

```bat
cd paginas-amarillas-lidl-madrid-v1.0.0\dotnet
build-windows.bat
publish\PaginasAmarillasLidlMadrid.exe --buscar leganes
publish\PaginasAmarillasLidlMadrid.exe --listar --json
publish\PaginasAmarillasLidlMadrid.exe --probar
```

Baldintzak: .NET 8 SDK edo berriagoa. Proiektuak `RollForward=LatestMajor` erabiltzen du, beraz runtime berriagoekin ere funtzionatzen du (adib. .NET 10).

## 5. Erreferentziazko pertsona bat gehitzea edo zuzentzea

1. Ireki `datos/datos.json` eta bilatu kontaktua bere `id`-aren bidez (adib. `lidl-es05030`).
2. Aldatu **dendaren orrialde ofizialeko datu publiko eta egiaztatuak bakarrik**. `personaReferencia` eremuan, izen publikorik ez badago, mantendu «Denda-kudeatzailea — … 900 958 311».
3. Balioztatu JSONa (koma batek fitxategia apurtzen du): `python3 -m json.tool datos/datos.json > /dev/null`.
4. Birsortu txertatutako kopia: `python3 tools/generar_datos_emergencia.py`.
5. Probatu berriro: `bash scripts/probar.sh`.

## 6. Proposatutako ariketak

1. Bilatu zure udalerria `--provincia <zure-udalerria>` erabiliz (azenturik gabe, badu). Zenbat denda daude?
2. Bilatu `--buscar encargado`: denda guztiek beren erreferentziazko pertsona erakusten dute karguaren arabera.
3. Konparatu `--area madrid` (97) eta `--provincia madrid` (46). Zein da aldea?
4. Esportatu `--listar --json` fitxategi batera eta ireki JSON editore batekin. Aurkitu `personaReferencia` bat.
5. (Aurreratua) Jarraitu bilaketa bati kodean: `buscar(...)`-k azentuak normalizatzen ditu (NFD) eta token guztiak kontaktuaren testuan agertzea eskatzen du.

## 7. Arazoen konponbidea

| Sintoma | Balizko kausa | Irtenbidea |
|---|---|---|
| «Emaitzarik ez» | Hitza ez dago inongo eremutan | Probatu udalerriarekin edo `--listar` |
| Ez du `datos.json` aurkitzen | Beste karpeta batetik exekutatzen duzu | Erabili `PAGINAS_LIDL_MADRID_JSON=bidea/datos.json` (txertatutako kopia erabiliko du) |
| `javac` errorea | JDK zaharregia | Instalatu JDK 17+ (`java -version`) |
| `dotnet` errorea | .NET 8 SDKrik ez | Instalatu <https://dotnet.microsoft.com/download/dotnet/8.0> helbidetik |
| JSON baliogabea editatu ondoren | Koma edo komatxo gehiegi | `python3 -m json.tool datos/datos.json`-k lerroa adierazten du |

## 8. Aginduen laburpena

`--listar` · `--buscar <testua>` · `--area <testua>` · `--cargo <testua>` · `--provincia <testua>` · `--id <id>` · `--probar` · `--help` · `--json`
