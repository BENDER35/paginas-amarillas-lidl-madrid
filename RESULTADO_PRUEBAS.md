# Resultado de las pruebas — Páginas Amarillas de los Lidl de Madrid (v1.0.0)

Fecha: 13 de diciembre de 2026 · Máquina: Linux (OpenJDK 25.0.5.1, .NET SDK 10.0.116)

## Resumen

| Prueba | Resultado |
|---|---|
| `scripts/probar.sh` (Java + .NET) | ✅ Todas superadas |
| Autoprueba Java (`--probar`, 102 contactos) | ✅ 11/11 |
| Autoprueba .NET (`--probar`, 102 contactos) | ✅ 11/11 |
| Modo interactivo Java (`buscar alcorcon`, `salir`) | ✅ |
| Salida `--json` válida, verificada con Python | ✅ Java: 102 contactos · .NET: búsqueda `madrid` = 97 |
| Fallback sin `datos/datos.json` (datos incrustados) | ✅ probado en Java copiando solo `build/` a una carpeta vacía |
| Lanzador `java/build-linux.sh` | ✅ (`--buscar leganes` → 4 resultados) |
| Publicación Windows `dotnet publish -r win-x64` | ✅ `.exe` PE32+ x86-64 generado (149 KB) |
| Búsqueda sin resultados (`zz-no-existe-999`) | ✅ mensaje correcto, sin fallos |

Autoprueba (`--probar`, idéntica en Java y en .NET): encuentra ≥2 tiendas buscando `mostoles` sin acento; encuentra Alcorcón (`alcorcon`) y Leganés (`leganes`) sin acento; encuentra la sede central buscando `montcada`; encuentra tiendas de la capital con dirección buscando `madrid`; filtra por área (≥90 en Comunidad de Madrid) y por localidad (`mostoles`); encuentra las ≥90 tiendas buscando `tienda`; verifica que la `personaReferencia` de encargado/a está presente; cero resultados ante texto inexistente; y teléfono central 900 958 311 presente.

## Incidencias encontradas y corregidas durante el desarrollo

1. **Función local `Verificar` ausente en .NET:** la primera compilación .NET falló con `CS0103: El nombre 'Verificar' no existe...` porque al adaptar la autoprueba se eliminó la definición de la función local. Se corrigió reinsertándola en `Program.cs`; tras el cambio, `scripts/probar.sh` pasó completo.
2. **Runtime .NET:** el proyecto va dirigido a `net8.0` con `<RollForward>LatestMajor</RollForward>` (patrón ya probado en proyectos anteriores), para funcionar también con runtimes superiores a .NET 8 sin reinstalar nada.

## Datos verificados en la fuente

- Buscador oficial de tiendas: https://www.lidl.es/s/es-ES/tiendas/
  (de cada ficha salen calle, número, código postal, ciudad, comunidad y horario regular semanal; consultado el 13-12-2026 y filtrado a la Comunidad de Madrid).
- Aviso legal oficial: https://www.lidl.es/c/aviso-legal/s10075786
  (LIDL SUPERMERCADOS, S.A.U., C/ Beat Oriol, s/n, Pol. Ind. La Granja, 08110 Montcada i Reixac (Barcelona); Tel. 900 958 311).
- Portal de ayuda: https://atencion-al-cliente.lidl.es/SelfServiceES/s/
- Empresa / sala de prensa: https://empresa.lidl.es/ y https://empresa.lidl.es/sala-de-prensa
- Empleo: https://empleo.lidl.es/es/index.htm

No se incluyen teléfono directo de tienda ni datos personales de encargados/as de tienda: Lidl los centraliza en el 900 958 311 y no los publica, así que no se inventan. El campo `personaReferencia` indica el cargo de referencia (encargado/a de tienda) en las 97 tiendas; cualquiera puede añadir personas concretas con datos públicos verificados editando `datos/datos.json` (ver la guía didáctica).

Recuento: 97 tiendas en la Comunidad de Madrid (46 en la ciudad de Madrid y 51 en otros 31 municipios: Alcalá de Henares 5, Leganés 4, Móstoles 3, Torrejón de Ardoz 3, Alcorcón/Aranjuez/Coslada/Fuenlabrada/Getafe/Majadahonda/Parla/Pinto/San Sebastián de los Reyes 2 cada uno, y 1 en Alcobendas, Arganda del Rey, Arroyomolinos, Boadilla del Monte, Collado Villalba, Colmenar Viejo, Galapagar, Las Rozas de Madrid, Mejorada del Campo, Navalcarnero, Rivas-Vaciamadrid, San Agustín de Guadalix, San Lorenzo del Escorial, Torrelodones, Tres Cantos, Valdemoro, Villalbilla y Villaviciosa de Odón). Más 5 servicios centrales = **102 contactos**.
