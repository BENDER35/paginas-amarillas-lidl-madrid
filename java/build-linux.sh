#!/usr/bin/env bash
# Compila la versión Java (Linux) y deja un ejecutable listo para usar.
# Requisitos: JDK 17 o superior (javac/java). Sin dependencias externas.
set -eu
cd "$(dirname "$0")"
mkdir -p build
javac -encoding UTF-8 -d build PaginasAmarillasLidlMadrid.java DatosEmergencia.java
# El lanzador busca datos/datos.json en el proyecto y, si no lo encuentra,
# el programa usa los datos incrustados de emergencia.
cat > paginas-amarillas-lidl-madrid <<'EOF'
#!/usr/bin/env bash
DIR="$(cd "$(dirname "$0")" && pwd)"
export PAGINAS_LIDL_MADRID_JSON="${PAGINAS_LIDL_MADRID_JSON:-$DIR/../datos/datos.json}"
# Si el JSON externo no existe, el programa usará los datos incrustados.
[ -f "$PAGINAS_LIDL_MADRID_JSON" ] || unset PAGINAS_LIDL_MADRID_JSON
if [ -f "$DIR/paginas-amarillas-lidl-madrid.jar" ]; then
  exec java -jar "$DIR/paginas-amarillas-lidl-madrid.jar" "$@"
else
  exec java -cp "$DIR/build" PaginasAmarillasLidlMadrid "$@"
fi
EOF
chmod +x paginas-amarillas-lidl-madrid
echo "Compilado. Prueba:  ./paginas-amarillas-lidl-madrid --buscar mostoles"
