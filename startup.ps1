# ═══════════════════════════════════════════════════════════════════════
# Blog Técnico: Grafos en Ciencia de Datos
# Script de Inicio Rápido para PowerShell (Windows)
# ═══════════════════════════════════════════════════════════════════════

Write-Host "╔═══════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  📊 BLOG TÉCNICO: GRAFOS EN CIENCIA DE DATOS            ║" -ForegroundColor Cyan
Write-Host "║  Script de Inicio - PowerShell                          ║" -ForegroundColor Cyan
Write-Host "╚═══════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Función para iniciar servidor
function Start-WebServer {
    Write-Host "🌐 Iniciando servidor web..." -ForegroundColor Green
    Write-Host ""
    
    if (Get-Command python3 -ErrorAction SilentlyContinue) {
        Write-Host "✅ Python3 encontrado" -ForegroundColor Green
        Write-Host "🔗 Accede a: http://localhost:8000" -ForegroundColor Yellow
        Write-Host "⚠️  Presiona Ctrl+C para detener el servidor" -ForegroundColor Yellow
        Write-Host ""
        python3 -m http.server 8000
    }
    elseif (Get-Command python -ErrorAction SilentlyContinue) {
        Write-Host "✅ Python encontrado" -ForegroundColor Green
        Write-Host "🔗 Accede a: http://localhost:8000" -ForegroundColor Yellow
        Write-Host "⚠️  Presiona Ctrl+C para detener el servidor" -ForegroundColor Yellow
        Write-Host ""
        python -m http.server 8000
    }
    elseif (Get-Command npx -ErrorAction SilentlyContinue) {
        Write-Host "✅ Node.js encontrado" -ForegroundColor Green
        Write-Host "🔗 Accede a: http://localhost:8000" -ForegroundColor Yellow
        Write-Host "⚠️  Presiona Ctrl+C para detener el servidor" -ForegroundColor Yellow
        Write-Host ""
        npx http-server
    }
    else {
        Write-Host "❌ No se encontró Python ni Node.js" -ForegroundColor Red
        Write-Host "Por favor, instala uno de los siguientes:" -ForegroundColor Red
        Write-Host "  - Python: https://www.python.org/downloads/" -ForegroundColor Yellow
        Write-Host "  - Node.js: https://nodejs.org/en/download/" -ForegroundColor Yellow
    }
}

# Función para abrir archivo
function Open-HTMLFile {
    Write-Host "📂 Abriendo index.html..." -ForegroundColor Green
    Start-Process "index.html"
}

# Función para mostrar estructura
function Show-ProjectStructure {
    Write-Host "📁 Estructura del proyecto:" -ForegroundColor Green
    Write-Host ""
    Write-Host "blog-grafos/" -ForegroundColor Cyan
    Write-Host "├── 📄 index.html" -ForegroundColor White
    Write-Host "├── 📄 test.html" -ForegroundColor White
    Write-Host "├── 🎨 styles.css" -ForegroundColor White
    Write-Host "├── 🔧 script.js" -ForegroundColor White
    Write-Host "├── 📖 README.md" -ForegroundColor White
    Write-Host "├── 📋 ESPECIFICACIONES.md" -ForegroundColor White
    Write-Host "├── 📄 INICIORAPIDO.txt" -ForegroundColor White
    Write-Host "├── 📄 RESUMEN_PROYECTO.txt" -ForegroundColor White
    Write-Host "├── 🔐 .gitignore" -ForegroundColor White
    Write-Host "├── 🎯 setup.sh" -ForegroundColor White
    Write-Host "├── 📁 posts/" -ForegroundColor Cyan
    Write-Host "│   ├── post1.html (Introducción a Grafos)" -ForegroundColor White
    Write-Host "│   ├── post2.html (Representación de Grafos)" -ForegroundColor White
    Write-Host "│   └── post3.html (Algoritmos de Recorrido)" -ForegroundColor White
    Write-Host "└── 📁 assets/ (Recursos futuros)" -ForegroundColor Cyan
    Write-Host ""
}

# Función para mostrar help
function Show-Help {
    Write-Host "📖 Información del Proyecto" -ForegroundColor Green
    Write-Host ""
    Write-Host "Blog Técnico sobre Grafos con:" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "✅ 3 Posts Técnicos Completos:" -ForegroundColor Green
    Write-Host "   1. Introducción a los Grafos" -ForegroundColor White
    Write-Host "   2. Representación de Grafos" -ForegroundColor White
    Write-Host "   3. Algoritmos de Recorrido (BFS/DFS)" -ForegroundColor White
    Write-Host ""
    Write-Host "✅ Características:" -ForegroundColor Green
    Write-Host "   - Diseño responsivo y profesional" -ForegroundColor White
    Write-Host "   - Visualizaciones Canvas interactivas" -ForegroundColor White
    Write-Host "   - Código de ejemplo en Python" -ForegroundColor White
    Write-Host "   - Tablas comparativas" -ForegroundColor White
    Write-Host "   - Menú desplegable responsivo" -ForegroundColor White
    Write-Host "   - Botón copiar código" -ForegroundColor White
    Write-Host ""
    Write-Host "📍 Ubicación: c:\Users\User\Downloads\blg" -ForegroundColor Yellow
    Write-Host ""
}

# Función para inicializar Git
function Init-GitRepo {
    Write-Host "🔐 Inicializando repositorio Git..." -ForegroundColor Green
    Write-Host ""
    
    if (Get-Command git -ErrorAction SilentlyContinue) {
        Write-Host "✅ Git encontrado" -ForegroundColor Green
        Write-Host ""
        Write-Host "Comandos a ejecutar:" -ForegroundColor Cyan
        Write-Host "  git init" -ForegroundColor White
        Write-Host "  git add ." -ForegroundColor White
        Write-Host "  git commit -m 'Initial commit: Blog Técnico sobre Grafos'" -ForegroundColor White
        Write-Host "  git branch -M main" -ForegroundColor White
        Write-Host "  git remote add origin https://github.com/TU_USUARIO/blog-grafos.git" -ForegroundColor White
        Write-Host "  git push -u origin main" -ForegroundColor White
        Write-Host ""
        
        $confirm = Read-Host "¿Ejecutar comandos Git ahora? (S/N)"
        if ($confirm -eq "S" -or $confirm -eq "s") {
            git init
            git add .
            git commit -m "Initial commit: Blog Técnico sobre Grafos"
            git branch -M main
            Write-Host "✅ Git inicializado. Recuerda agregar tu URL remota." -ForegroundColor Green
        }
    }
    else {
        Write-Host "❌ Git no encontrado" -ForegroundColor Red
        Write-Host "Descárgalo desde: https://git-scm.com/" -ForegroundColor Yellow
    }
}

# Menú principal
while ($true) {
    Write-Host ""
    Write-Host "Selecciona una opción:" -ForegroundColor Yellow
    Write-Host "1. 🚀 Iniciar servidor web (http://localhost:8000)" -ForegroundColor Cyan
    Write-Host "2. 📂 Abrir index.html en navegador" -ForegroundColor Cyan
    Write-Host "3. 📁 Ver estructura del proyecto" -ForegroundColor Cyan
    Write-Host "4. 📖 Ver información" -ForegroundColor Cyan
    Write-Host "5. 🔐 Inicializar Git" -ForegroundColor Cyan
    Write-Host "6. ❌ Salir" -ForegroundColor Cyan
    Write-Host ""
    
    $option = Read-Host "Opción (1-6)"
    
    switch ($option) {
        "1" {
            Clear-Host
            Start-WebServer
            break
        }
        "2" {
            Open-HTMLFile
            Write-Host "✅ Abriendo en navegador..." -ForegroundColor Green
        }
        "3" {
            Clear-Host
            Show-ProjectStructure
        }
        "4" {
            Clear-Host
            Show-Help
        }
        "5" {
            Clear-Host
            Init-GitRepo
        }
        "6" {
            Write-Host ""
            Write-Host "¡Gracias por usar el Blog de Grafos! 📊" -ForegroundColor Green
            Write-Host "Más información en README.md" -ForegroundColor Cyan
            exit
        }
        default {
            Write-Host "❌ Opción no válida. Intenta de nuevo." -ForegroundColor Red
        }
    }
}
