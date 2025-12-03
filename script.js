// ===== MENU RESPONSIVE =====
document.addEventListener('DOMContentLoaded', function() {
    const menuToggle = document.getElementById('menuToggle');
    const navbarMenu = document.querySelector('.navbar__menu');
    
    if (menuToggle && navbarMenu) {
        menuToggle.addEventListener('click', function() {
            navbarMenu.classList.toggle('active');
            
            // Cambiar el ícono del menú
            if (navbarMenu.classList.contains('active')) {
                menuToggle.textContent = '✕';
            } else {
                menuToggle.textContent = '☰';
            }
        });
        
        // Cerrar menú al hacer clic en un enlace
        const navLinks = navbarMenu.querySelectorAll('.navbar__link');
        navLinks.forEach(link => {
            link.addEventListener('click', function() {
                navbarMenu.classList.remove('active');
                menuToggle.textContent = '☰';
            });
        });
    }
    
    // Marcar el enlace activo basado en la URL actual
    setActiveNavLink();
});

// Función para establecer el enlace activo
function setActiveNavLink() {
    const currentLocation = location.pathname;
    const navLinks = document.querySelectorAll('.navbar__link');
    
    navLinks.forEach(link => {
        const href = link.getAttribute('href');
        
        // Comparar rutas
        if (currentLocation.includes(href) || 
            (currentLocation.endsWith('/') && href === 'index.html') ||
            (currentLocation.endsWith('index.html') && href === 'index.html')) {
            link.classList.add('active');
        } else {
            link.classList.remove('active');
        }
    });
}

// ===== ANIMACIONES AL SCROLL =====
const observerOptions = {
    threshold: 0.1,
    rootMargin: '0px 0px -50px 0px'
};

const observer = new IntersectionObserver(function(entries) {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            entry.target.style.opacity = '1';
            entry.target.style.transform = 'translateY(0)';
            observer.unobserve(entry.target);
        }
    });
}, observerOptions);

// Aplicar observador a elementos con clase 'animate-on-scroll'
document.addEventListener('DOMContentLoaded', function() {
    const animateElements = document.querySelectorAll('.feature-card, .post-preview, .code-block');
    
    animateElements.forEach(element => {
        element.style.opacity = '0';
        element.style.transform = 'translateY(20px)';
        element.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
        observer.observe(element);
    });
});

// ===== SMOOTH SCROLL BEHAVIOR =====
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function(e) {
        e.preventDefault();
        const target = document.querySelector(this.getAttribute('href'));
        if (target) {
            target.scrollIntoView({
                behavior: 'smooth',
                block: 'start'
            });
        }
    });
});

// ===== COPIAR CÓDIGO A PORTAPAPELES =====
function addCopyButtons() {
    const codeBlocks = document.querySelectorAll('.code-block pre');
    
    codeBlocks.forEach((block, index) => {
        const button = document.createElement('button');
        button.innerHTML = '📋 Copiar';
        button.className = 'copy-btn';
        button.style.cssText = `
            position: absolute;
            top: 10px;
            right: 10px;
            padding: 8px 12px;
            background-color: #3498db;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 0.85rem;
            font-weight: 600;
            transition: background-color 0.3s ease;
        `;
        
        button.addEventListener('mouseover', function() {
            this.style.backgroundColor = '#2980b9';
        });
        
        button.addEventListener('mouseout', function() {
            this.style.backgroundColor = '#3498db';
        });
        
        button.addEventListener('click', function() {
            const code = block.innerText;
            navigator.clipboard.writeText(code).then(() => {
                const originalText = button.innerHTML;
                button.innerHTML = '✓ Copiado!';
                setTimeout(() => {
                    button.innerHTML = originalText;
                }, 2000);
            }).catch(err => {
                console.error('Error al copiar:', err);
            });
        });
        
        // Envolver el bloque pre en un contenedor con posición relativa
        const container = block.parentElement;
        container.style.position = 'relative';
        container.insertBefore(button, block);
    });
}

document.addEventListener('DOMContentLoaded', addCopyButtons);

// ===== TABLE OF CONTENTS (Opcional) =====
function generateTableOfContents() {
    const article = document.querySelector('.article');
    if (!article) return;
    
    const headings = article.querySelectorAll('h2, h3');
    
    if (headings.length < 2) return;
    
    const toc = document.createElement('div');
    toc.className = 'table-of-contents';
    toc.style.cssText = `
        background: #f8f9fa;
        border: 1px solid #bdc3c7;
        border-radius: 4px;
        padding: 1.5rem;
        margin-bottom: 2rem;
    `;
    
    const tocTitle = document.createElement('h3');
    tocTitle.textContent = 'Tabla de Contenidos';
    tocTitle.style.cssText = 'margin-top: 0; color: #3498db; font-size: 1.2rem;';
    toc.appendChild(tocTitle);
    
    const tocList = document.createElement('ul');
    tocList.style.cssText = 'list-style: none; padding-left: 0;';
    
    let h2Counter = 0;
    
    headings.forEach((heading, index) => {
        const id = heading.id || `heading-${index}`;
        heading.id = id;
        
        const listItem = document.createElement('li');
        const link = document.createElement('a');
        
        link.href = `#${id}`;
        link.textContent = heading.textContent;
        link.style.cssText = 'color: #3498db; text-decoration: none; transition: color 0.3s ease;';
        
        link.addEventListener('mouseover', function() {
            this.style.color = '#2980b9';
        });
        
        link.addEventListener('mouseout', function() {
            this.style.color = '#3498db';
        });
        
        if (heading.tagName === 'H2') {
            h2Counter++;
            listItem.style.cssText = 'margin-bottom: 0.5rem;';
        } else {
            listItem.style.cssText = 'margin-left: 1.5rem; margin-bottom: 0.3rem; font-size: 0.95rem;';
        }
        
        listItem.appendChild(link);
        tocList.appendChild(listItem);
    });
    
    toc.appendChild(tocList);
    
    // Insertar tabla de contenidos después del header del artículo
    const articleHeader = article.querySelector('.article__header');
    if (articleHeader) {
        articleHeader.insertAdjacentElement('afterend', toc);
    }
}

document.addEventListener('DOMContentLoaded', generateTableOfContents);

// ===== DARK MODE TOGGLE (Opcional) =====
function initializeDarkMode() {
    // Comprobar preferencia guardada
    const savedMode = localStorage.getItem('darkMode');
    
    if (savedMode === 'true') {
        enableDarkMode();
    }
}

function enableDarkMode() {
    document.body.style.backgroundColor = '#1a1a1a';
    document.body.style.color = '#e0e0e0';
    
    localStorage.setItem('darkMode', 'true');
}

function disableDarkMode() {
    document.body.style.backgroundColor = '#ecf0f1';
    document.body.style.color = '#2c3e50';
    
    localStorage.setItem('darkMode', 'false');
}

// ===== ESTADÍSTICAS DE LECTURA =====
function addReadingTime() {
    const article = document.querySelector('.article');
    if (!article) return;
    
    const text = article.innerText;
    const words = text.trim().split(/\s+/).length;
    const readingTime = Math.ceil(words / 200); // 200 palabras por minuto
    
    const meta = document.querySelector('.article__meta');
    if (meta) {
        const timeSpan = document.createElement('span');
        timeSpan.textContent = `⏱️ ${readingTime} min de lectura`;
        meta.appendChild(timeSpan);
    }
}

document.addEventListener('DOMContentLoaded', addReadingTime);

// ===== SCROLL TO TOP BUTTON =====
function createScrollToTopButton() {
    const button = document.createElement('button');
    button.innerHTML = '↑';
    button.id = 'scrollToTop';
    button.style.cssText = `
        position: fixed;
        bottom: 30px;
        right: 30px;
        background-color: #3498db;
        color: white;
        border: none;
        border-radius: 50%;
        width: 50px;
        height: 50px;
        font-size: 24px;
        cursor: pointer;
        display: none;
        z-index: 99;
        transition: background-color 0.3s ease, opacity 0.3s ease;
        opacity: 0;
        pointer-events: none;
        font-weight: bold;
    `;
    
    document.body.appendChild(button);
    
    window.addEventListener('scroll', function() {
        if (window.pageYOffset > 300) {
            button.style.display = 'block';
            setTimeout(() => {
                button.style.opacity = '1';
                button.style.pointerEvents = 'auto';
            }, 10);
        } else {
            button.style.opacity = '0';
            button.style.pointerEvents = 'none';
            setTimeout(() => {
                button.style.display = 'none';
            }, 300);
        }
    });
    
    button.addEventListener('click', function() {
        window.scrollTo({
            top: 0,
            behavior: 'smooth'
        });
    });
    
    button.addEventListener('mouseover', function() {
        this.style.backgroundColor = '#2980b9';
    });
    
    button.addEventListener('mouseout', function() {
        this.style.backgroundColor = '#3498db';
    });
}

document.addEventListener('DOMContentLoaded', createScrollToTopButton);

// ===== LAZY LOADING DE IMÁGENES (Futuro) =====
function initLazyLoading() {
    if ('IntersectionObserver' in window) {
        const imageObserver = new IntersectionObserver((entries, observer) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    const img = entry.target;
                    img.src = img.dataset.src;
                    img.classList.remove('lazy');
                    imageObserver.unobserve(img);
                }
            });
        });
        
        const lazyImages = document.querySelectorAll('img.lazy');
        lazyImages.forEach(img => imageObserver.observe(img));
    }
}

document.addEventListener('DOMContentLoaded', initLazyLoading);

// ===== ANALYTICS BÁSICO =====
function trackPageView() {
    const pageInfo = {
        page: window.location.pathname,
        title: document.title,
        timestamp: new Date().toISOString()
    };
    
    console.log('Page View:', pageInfo);
    
    // Aquí se podría enviar a un servicio analytics
    // fetch('/api/analytics', { method: 'POST', body: JSON.stringify(pageInfo) });
}

document.addEventListener('DOMContentLoaded', trackPageView);

// ===== INICIALIZAR TODO =====
document.addEventListener('DOMContentLoaded', function() {
    initializeDarkMode();
});
