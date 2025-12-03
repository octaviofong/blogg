# Blog Técnico: Grafos en Ciencia de Datos

Un blog técnico interactivo dedicado a enseñar sobre la estructura de datos **Grafos** (Graphs). Incluye posts detallados con contenido técnico, visualizaciones interactivas y ejemplos de código.

## 🎯 Características

✅ **3 Posts Técnicos Completos:**
1. **Introducción a los Grafos** - Conceptos fundamentales y tipos de grafos
2. **Representación de Grafos** - Lista de adyacencia vs Matriz de adyacencia
3. **Algoritmos de Recorrido** - BFS y DFS con ejemplos visuales

✅ **Diseño Responsivo:**
- Layout adaptable para dispositivos móviles, tablets y desktops
- Navegación intuitiva y sticky navbar
- Paleta de colores profesional

✅ **Visualizaciones Interactivas:**
- Diagramas de grafos dibujados con Canvas
- Comparaciones visuales de representaciones
- Animaciones al scroll

✅ **Contenido Técnico:**
- Explicaciones claras y detalladas
- Bloques de código con sintaxis monoespaciada
- Tablas comparativas y ejemplos prácticos
- Implementaciones en Python

✅ **Interactividad con JavaScript:**
- Menú desplegable responsivo
- Botón copiar código
- Tabla de contenidos generada automáticamente
- Botón scroll to top
- Tiempo estimado de lectura

## 📁 Estructura del Proyecto

```
blog-grafos/
├── index.html                 # Página principal
├── styles.css                 # Estilos globales
├── script.js                  # JavaScript interactivo
├── posts/
│   ├── post1.html            # Introducción a Grafos
│   ├── post2.html            # Representación de Grafos
│   └── post3.html            # Algoritmos de Recorrido
├── assets/                    # Carpeta para futuros recursos
├── README.md                  # Este archivo
└── .gitignore                 # Archivos a ignorar en Git
```

## 🚀 Comenzar

### Opción 1: Abrir localmente
1. Clona el repositorio:
```bash
git clone https://github.com/fernandojoselopez2552/blog-grafos.git
cd blog-grafos
```

2. Abre el archivo `index.html` en tu navegador:
```bash
# En Windows
start index.html

# En macOS
open index.html

# En Linux
xdg-open index.html
```

### Opción 2: Servir localmente (recomendado)
```bash
# Usando Python 3
python -m http.server 8000

# Usando Python 2
python -m SimpleHTTPServer 8000

# Usando Node.js (http-server)
npx http-server
```

Luego accede a: `http://localhost:8000`

## 📖 Contenido

### Post 1: Introducción a los Grafos
- ¿Qué es un grafo?
- Conceptos clave: vértices, aristas, grado
- Tipos de grafos: dirigidos, no dirigidos, ponderados
- Aplicaciones prácticas
- Visualización interactiva de un grafo de 5 nodos

### Post 2: Representación de Grafos
- Lista de Adyacencia (ventajas/desventajas)
- Matriz de Adyacencia (ventajas/desventajas)
- Comparación de complejidad
- Cuándo usar cada representación
- Visualización comparativa
- Código de ejemplo en Python

### Post 3: Algoritmos Fundamentales de Recorrido
- **BFS (Breadth-First Search):**
  - Algoritmo nivel por nivel
  - Uso de cola
  - Aplicaciones
  - Complejidad O(V + E)

- **DFS (Depth-First Search):**
  - Algoritmo en profundidad
  - Uso de pila/recursión
  - Aplicaciones
  - Complejidad O(V + E)

- Tabla comparativa BFS vs DFS
- Ejemplos de detección de ciclos
- Visualización de ambos algoritmos

## 🎨 Diseño

### Paleta de Colores
- **Primario:** #3498db (Azul moderno)
- **Primario Oscuro:** #2980b9
- **Secundario:** #e74c3c (Rojo para énfasis)
- **Acento:** #2ecc71 (Verde)
- **Texto:** #2c3e50 (Gris oscuro)
- **Fondo:** #ecf0f1 (Gris claro)

### Tipografía
- **Principal:** Segoe UI / Tahoma / Verdana
- **Código:** Courier New
- **Tamaños responsive** desde 1.5rem en móvil hasta 2.5rem en desktop

## 📱 Responsive Design

- **Mobile First:** Optimizado para smartphones
- **Tablet:** Layout adaptado para pantallas medias
- **Desktop:** Experiencia completa con máximo ancho de 1200px
- Media queries en 768px y 480px

## 🔧 Características Técnicas

### HTML5
- Semántica correcta (header, nav, main, article, footer)
- Meta tags responsivos
- Accesibilidad básica

### CSS
- Variables CSS para temas consistentes
- Grid y Flexbox para layouts
- Animaciones smooth
- Transiciones predefinidas
- Media queries responsive

### JavaScript
- Menú responsivo con toggle
- Canvas para visualizaciones de grafos
- Intersection Observer para animaciones al scroll
- Copiar código a portapapeles
- Tabla de contenidos automática
- Scroll to top button
- Tracking de página

## 🌐 Navegación

- **Inicio:** Página principal con presentación
- **Posts:** Enlaces a cada post técnico
- **Footer:** Links a GitHub y repositorio
- Navegación entre posts (siguiente/anterior)

## 💡 Mejoras Futuras

- [ ] Dark mode toggle
- [ ] Sistema de comentarios
- [ ] Search funcional
- [ ] Tags y categorías
- [ ] Más posts (algoritmos de shortest path, etc.)
- [ ] Animaciones de algoritmos paso a paso
- [ ] Quizzes y ejercicios interactivos
- [ ] Sistema de referencias bibliográficas

## 📝 Licencia

Este proyecto está bajo licencia MIT. Puedes usarlo, modificarlo y distribuirlo libremente.

## 👤 Autor

**Fernando López**
- GitHub: [@fernandojoselopez2552](https://github.com/fernandojoselopez2552)
- Repositorio: [blog-grafos](https://github.com/fernandojoselopez2552/blog-grafos)

## 📧 Contacto

Para sugerencias, reportes de errores o colaboraciones, abre un issue en el repositorio.

---

**Última actualización:** 3 de diciembre de 2025

¡Disfruta aprendiendo sobre Grafos! 📊✨
