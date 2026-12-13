# Madrilgo Lidl dendak — orrialde horiak

**Madrilgo** (Madrilgo Erkidegoa) Lidl denden **harremanetarako datuak eta erreferentziazko pertsonak** bilatzeko tresna lokala: 97 denda helbide eta ordutegi ofizialekin (46 Madril hirian eta 51 beste udalerrietan) gehi 5 zerbitzu zentral —bezeroarentzako arreta, denda-bilatzaile ofiziala, enplegua, egoitza nagusia eta prentsa gela— = **102 kontaktu**.

- 🇪🇸 Español: `README.md` · 🇬🇧 English: `README.en.md` · 🇪🇺 Euskara: `README.eu.md` · 🇦🇸 Bable/Asturianu: `README.ast.md`
- 📖 Irakasteko gida 4 hizkuntzetan: `docs/GUIA_DIDACTICA_ES.md`, `docs/GUIA_DIDACTICA_EN.md`, `docs/GUIA_DIDACTICA_EU.md`, `docs/GUIA_DIDACTICA_AST.md`

## «Erreferentziazko pertsonak»ri buruzko ohar garrantzitsua

Lidlek **ez du argitaratzen** denda bakoitzaren telefono zuzena ezta denda-kudeatzaileen izen pertsonalik ere. Horregatik programa honek **ez ditu asmatzen** izenak ezta denda-telefonoak: `personaReferencia` eremuan erreferentziazko kargua adierazten da («Denda-kudeatzailea — galdetu dendan bertan edo deitu zebe zenbaki zentralera: **900 958 311**»), eta edonorrek **publikoa eta egiaztatua** den izen bat gehitu dezake `datos/datos.json` editatuz (ikus gida). Webgune ofizialak beti du lehentasuna: <https://www.lidl.es/s/es-ES/tiendas/>

Iturriak (2026-12-13an kontsultatuak): Lidlren denda-bilatzaile ofiziala eta lege-ohar ofiziala (LIDL SUPERMERCADOS, S.A.U., C/ Beat Oriol, s/n, Pol. Ind. La Granja, 08110 Montcada i Reixac (Bartzelona); tel. 900 958 311).

## Bertsioak

| Plataforma | Hizkuntza | Nola konpilatu |
|---|---|---|
| 🐧 Linux | Java (JDK 17+, mendekotasunik gabe) | `bash java/build-linux.sh` |
| 🪟 Windows | .NET 8 (`dotnet publish`) | `dotnet\publish\PaginasAmarillasLidlMadrid.exe` — ikusi `dotnet/README-WINDOWS.md` eta `dotnet/build-windows.bat` |

Bi bertsioek `datos/datos.json` partekatzen dute, azentuak eta maiuskulak bereizi gabe bilatzen dute, eta txertatutako larrialdietako kopia bat dakarte fitxategia aurkitzen ez badute.

## Hasiera azkarra

**Linux (Java):**

```bash
bash java/build-linux.sh
./java/paginas-amarillas-lidl-madrid --buscar mostoles
./java/paginas-amarillas-lidl-madrid --provincia alcorcon
./java/paginas-amarillas-lidl-madrid                        # modu interaktiboa
./java/paginas-amarillas-lidl-madrid --probar               # autoproba
```

**Windows (.NET):**

```bat
dotnet\build-windows.bat
dotnet\publish\PaginasAmarillasLidlMadrid.exe --buscar leganes
dotnet\publish\PaginasAmarillasLidlMadrid.exe --listar --json
```

Aginduak: `--listar`, `--buscar <testua>`, `--area <testua>`, `--cargo <testua>`, `--provincia <testua>` (`--grupo` bera da), `--id <id>`, `--probar`, `--help`, eta `--json` JSON irteerarako. Argumenturik gabe modu interaktiboan sartzen da (`buscar alcorcon`, `listar`, `salir`…).

Adibideak: `--buscar mostoles` · `--buscar alcorcon` (azenturik gabe ere balio du) · `--area madrid` (97 denda) · `--provincia madrid` (46 hiriburuan).

## Probak

```bash
bash scripts/probar.sh        # Java + .NET: autoprobak, modu interaktiboa, JSON baliozkoa
```

Autoproben (`--probar`, 11 egiaztapen bertsio bakoitzean) Móstoles/Alcorcón/Leganés azenturik gabe, egoitza nagusia `montcada` bilatuz, Madril eremua, denda-kudeatzailearen erreferentziazko pertsona eta 900 958 311 zenbaki zentrala egiaztatzen dituzte. Xehetasunak `RESULTADO_PRUEBAS.md` fitxategian.

## Egitura

```
datos/datos.json          102 kontaktuak (editagarria; ikusi gida)
java/                     Linux bertsioa (Java): PaginasAmarillasLidlMadrid.java + DatosEmergencia.java
dotnet/                   Windows bertsioa (.NET 8): Program.cs + DatosEmergencia.cs
docs/                     Irakasteko gida ES / EN / EU / AST
scripts/                  probar.sh · mirror_sync.sh · crear-release-zip.sh
tools/generar_datos_emergencia.py   Txertatutako kopia birsortzen du datos.json-etik
```

## GitHub ↔ GitLab ispilu

Biltegi nagusia GitHub-en (`BENDER35/paginas-amarillas-lidl-madrid`), GitLab-en ispilu automatiko bidirectional batekin (`BENDER_5000/paginas-amarillas-lidl-madrid`): `Mirror GitHub -> GitLab` workflow-a + `.gitlab-ci.yml`-ko `mirror-a-github` lana + 15 minutuko programatutako babes-lana + `scripts/mirror_sync.sh` eskuzko erreskate gisa. Ikusi `VERIFICACION_MIRROR.md`.

## Release

```bash
bash scripts/crear-release-zip.sh v1.0.0 dist   # ZIP-a Java (.jar) + Windows (.exe win-x64) batera
```

MIT lizentzia — ikusi `LICENSE`.

<!-- email-linkedin-v1.1.0 -->
## Posta elektronikoaren eta LinkedInen bidezko bilaketa (v1.1.0, 2026-12-13)

Serie honetako datu-base guztiek posta elektronikoaren eta LinkedIn kontuaren bidezko bilaketa onartzen dute. Mendekotasunik gabeko tresna komun:

```bash
python3 buscar_contactos.py --email testua
python3 buscar_contactos.py --linkedin enpresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

`email_verificacion` zutabeak posta bakoitzaren egoera erakusten du (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) eta `linkedin` zutabeak egiaztatutako enpresa orria dauka existitzen bada. Xehetasunak: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.
