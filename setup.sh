#!/bin/bash

# ==============================================
# Blog Técnico: Grafos en Ciencia de Datos
# Script de Setup y Desarrollo
# ==============================================

echo "🚀 Blog Técnico: Grafos en Ciencia de Datos"
echo "=========================================="
echo ""

# Detectar sistema operativo
OS="Linux"
if [[ "$OSTYPE" == "darwin"* ]]; then
    OS="macOS"
elif [[ "$OSTYPE" == "msys" || "$OSTYPE" == "cygwin" ]]; then
    OS="Windows"
fi

echo "📱 Sistema operativo detectado: $OS"
echo ""

# Función para iniciar servidor
start_server() {
    echo "🌐 Iniciando servidor web..."
    echo ""
    
    # Comprobar si Python está disponible
    if command -v python3 &> /dev/null; then
        echo "✅ Python3 encontrado"
        echo "🔗 Accede a: http://localhost:8000"
        echo "⚠️  Presiona Ctrl+C para detener el servidor"
        python3 -m http.server 8000
    elif command -v python &> /dev/null; then
        echo "✅ Python encontrado"
        echo "🔗 Accede a: http://localhost:8000"
        echo "⚠️  Presiona Ctrl+C para detener el servidor"
        python -m http.server 8000
    elif command -v npx &> /dev/null; then
        echo "✅ Node.js encontrado"
        echo "🔗 Accede a: http://localhost:8000"
        echo "⚠️  Presiona Ctrl+C para detener el servidor"
        npx http-server
    else
        echo "❌ No se encontró Python ni Node.js"
        echo "Por favor, instala uno de los siguientes:"
        echo "  - Python: https://www.python.org/downloads/"
        echo "  - Node.js: https://nodejs.org/en/download/"
        exit 1
    fi
}

# Menú principal
echo "Selecciona una opción:"
echo "1. Iniciar servidor web"
echo "2. Abrir archivo index.html"
echo "3. Ver estructura del proyecto"
echo "4. Ayuda"
echo ""

read -p "Opción (1-4): " option

case $option in
    1)
        start_server
        ;;
    2)
        echo "📂 Abriendo index.html..."
        if [[ "$OS" == "macOS" ]]; then
            open index.html
        elif [[ "$OS" == "Windows" ]]; then
            start index.html
        else
            xdg-open index.html
        fi
        ;;
    3)
        echo "📁 Estructura del proyecto:"
        echo ""
        tree -L 2 2>/dev/null || find . -maxdepth 2 -print | sed -e 's;[^/]*/;|____;g;s;____|; |;g'
        ;;
    4)
        echo "📖 Ayuda"
        echo ""
        echo "Este es un blog técnico sobre Grafos en Ciencia de Datos."
        echo ""
        echo "Archivos principales:"
        echo "  - index.html      : Página principal"
        echo "  - styles.css      : Estilos globales"
        echo "  - script.js       : Funcionalidad interactiva"
        echo "  - posts/post*.html : Posts técnicos"
        echo "  - README.md       : Documentación completa"
        echo ""
        echo "Para más información, abre README.md"
        ;;
    *)
        echo "❌ Opción no válida"
        ;;
esac
