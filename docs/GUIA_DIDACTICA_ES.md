# Guía didáctica — Páginas Amarillas de los Lidl de Madrid

## 1. ¿Qué aprenderás?

- Buscar tiendas Lidl de la Comunidad de Madrid por localidad, dirección o palabra clave, sin preocuparte por los acentos.
- Entender qué datos son **públicos** (dirección, horario, teléfono central 900 958 311) y cuáles **no se inventan** (nombre personal del encargado/a, teléfono directo de tienda), porque Lidl no los publica.
- Compilar y ejecutar el mismo programa en dos tecnologías: **Java en Linux** y **.NET en Windows**.
- Editar `datos/datos.json` para añadir una persona de referencia **pública y verificada**, y regenerar la copia incrustada.
- Ejecutar las autopruebas (`--probar` y `scripts/probar.sh`) y entender sus resultados.

## 2. Conceptos previos (en 1 minuto)

- **Directorio / páginas amarillas**: lista de contactos con nombre, tipo, dirección, web y notas.
- **JSON** (`datos/datos.json`): texto estructurado que el programa lee. Cada contacto es un objeto `{ "id": ..., "nombre": ..., "personaReferencia": ..., ... }`.
- **Persona de referencia**: en una tienda Lidl es el/la encargado/a de tienda. Como Lidl no publica su nombre, el programa muestra el cargo y el teléfono central. Nunca escribas datos privados ni inventados.
- **Autoprueba (`--probar`)**: 11 comprobaciones automáticas (búsquedas con y sin acento, área Madrid, teléfono central…). Si alguna falla, el programa sale con código ≠ 0.

## 3. Paso a paso — Linux (Java)

```bash
cd paginas-amarillas-lidl-madrid-v1.0.0
bash java/build-linux.sh                                   # compila (categoría Java)
./java/paginas-amarillas-lidl-madrid --buscar mostoles     # 3 tiendas de Móstoles
./java/paginas-amarillas-lidl-madrid --buscar alcorcon     # sin acento: ¡funciona!
./java/paginas-amarillas-lidl-madrid --provincia madrid    # 46 de la capital
./java/paginas-amarillas-lidl-madrid --area madrid         # 97 de la Comunidad
./java/paginas-amarillas-lidl-madrid --probar              # autoprueba
./java/paginas-amarillas-lidl-madrid                       # modo interactivo
```

En modo interactivo escribe `buscar leganes`, `listar`, `area madrid` o `salir`. Añade `--json` para obtener la respuesta en JSON (útil para conectar con otros programas).

## 4. Paso a paso — Windows (.NET 8)

```bat
cd paginas-amarillas-lidl-madrid-v1.0.0\dotnet
build-windows.bat
publish\PaginasAmarillasLidlMadrid.exe --buscar leganes
publish\PaginasAmarillasLidlMadrid.exe --listar --json
publish\PaginasAmarillasLidlMadrid.exe --probar
```

Requisitos: SDK de .NET 8 o superior. El proyecto usa `RollForward=LatestMajor`, así que también funciona con runtimes posteriores (p. ej. .NET 10).

## 5. Añadir o corregir una persona de referencia

1. Abre `datos/datos.json` y localiza el contacto por su `id` (p. ej. `lidl-es05030`).
2. Cambia **solo** datos públicos y verificados en la ficha oficial de la tienda. En `personaReferencia` mantén, si no hay nombre público, la fórmula «Encargado/a de tienda — … 900 958 311».
3. Valida el JSON (un error de comas rompe el archivo): `python3 -m json.tool datos/datos.json > /dev/null`.
4. Regenera la copia incrustada: `python3 tools/generar_datos_emergencia.py`.
5. Vuelve a probar: `bash scripts/probar.sh`.

## 6. Ejercicios propuestos

1. Busca tu municipio con `--provincia <tu-ciudad>` (sin acento si lo tiene). ¿Cuántas tiendas hay?
2. Busca con `--buscar encargado`: todas las tiendas muestran su persona de referencia por cargo.
3. Compara `--area madrid` (97) con `--provincia madrid` (46). ¿Qué diferencia hay?
4. Exporta `--listar --json` a un archivo y ábrelo con un editor de JSON. Localiza un `personaReferencia`.
5. (Avanzado) Sigue una búsqueda en el código: `buscar(...)` normaliza acentos (NFD) y exige que todos los tokens aparezcan en el texto del contacto.

## 7. Resolución de problemas

| Síntoma | Causa probable | Solución |
|---|---|---|
| «Sin resultados» | Palabra no presente en ningún campo | Prueba con la localidad o con `--listar` |
| No encuentra el `datos.json` | Ejecutas desde otra carpeta | Usa la variable `PAGINAS_LIDL_MADRID_JSON=ruta/datos.json` (el programa usará la copia incrustada) |
| Error `javac` | JDK demasiado antiguo | Instala JDK 17+ (`java -version`) |
| Error `dotnet` | Sin SDK de .NET 8 | Instálalo desde <https://dotnet.microsoft.com/download/dotnet/8.0> |
| JSON inválido tras editar | Coma o comilla de más | `python3 -m json.tool datos/datos.json` señala la línea |

## 8. Resumen de comandos

`--listar` · `--buscar <texto>` · `--area <texto>` · `--cargo <texto>` · `--provincia <texto>` · `--id <id>` · `--probar` · `--help` · `--json`
