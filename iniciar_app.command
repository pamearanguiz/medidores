#!/bin/bash
# Script para iniciar el servidor local de Medidores360
cd "$(dirname "$0")"

clear
echo "============================================="
echo "   Iniciando Servidor Local - Medidores360   "
echo "============================================="
echo ""

PORT=8000

# Intentar con Python 3
if command -v python3 >/dev/null 2>&1; then
    echo "✔ Detectado Python 3. Iniciando servidor en puerto $PORT..."
    python3 -m http.server $PORT &
    PID=$!
# Intentar con Node/npx
elif command -v npx >/dev/null 2>&1; then
    echo "✔ Detectado Node/npx. Iniciando servidor en puerto $PORT..."
    npx -y serve -l $PORT . &
    PID=$!
# Intentar con Python 2 (macOS antiguos)
elif command -v python >/dev/null 2>&1; then
    echo "✔ Detectado Python 2. Iniciando servidor en puerto $PORT..."
    python -m SimpleHTTPServer $PORT &
    PID=$!
else
    echo "❌ Error: Se requiere Python o Node.js para iniciar el servidor local."
    echo "Intenta abrir el archivo 'index.html' directamente en tu navegador,"
    echo "pero ten en cuenta que el modo sin conexión (Service Worker) no funcionará."
    read -p "Presiona Enter para salir..."
    exit 1
fi

sleep 1.2

# Abrir en el navegador predeterminado
if command -v open >/dev/null 2>&1; then
    open "http://localhost:$PORT"
else
    echo "Abre tu navegador e ingresa a: http://localhost:$PORT"
fi

echo ""
echo "---------------------------------------------"
echo "Servidor corriendo en: http://localhost:$PORT"
echo "Para detener el servidor, cierra esta ventana"
echo "o presiona Ctrl + C en la terminal."
echo "---------------------------------------------"
echo ""

# Esperar a que el proceso del servidor termine
wait $PID
