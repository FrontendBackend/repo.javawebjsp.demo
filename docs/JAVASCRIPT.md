# Estructura de JavaScript

Este documento describe la organización del código JavaScript en el proyecto.

## Archivos JavaScript

### 1. `js/app.js` (Base de la aplicación)
- **Propósito**: Punto de entrada principal y utilidades globales
- **Contenido**:
  - Namespace global `APP`
  - Funcion `APP.init()` - Inicializa la aplicación
  - Función `APP.notify()` - Muestra notificaciones
  - Función `APP.request()` - Utilidad AJAX
- **Carga**: En todas las páginas dentro de `admin-layout.jsp`
- **Uso**: Base para todos los demás scripts

### 2. `js/modal.js` (Modal de confirmación)
- **Propósito**: Maneja el modal de confirmación para eliminar personas
- **Contenido**:
  - Lógica IIFE para aislar el scope
  - Event listeners para botones de eliminar
  - Funciones `showModal()` y `hideModal()`
  - Manejo de Escape y clicks fuera del modal
- **Carga**: Solo en `/persons` (persons-content.jsp)
- **Dependencias**: Ninguna (funciona de forma independiente)

## Convenciones

1. **IIFE (Immediately Invoked Function Expression)**: Todos los scripts usan funciones autoejecutables para evitar contaminación del scope global
2. **Namespace APP**: Para funcionalidades globales, usar `window.APP`
3. **Atributos data-**: Para pasar datos del servidor (ej: `data-context-path`)
4. **Comentarios JSDoc**: Documentar funciones públicas con formato JSDoc

## Cómo añadir nuevo JavaScript

1. Crear archivo en `src/main/webapp/js/`
2. Usar IIFE para encapsular el código
3. Si necesita datos del servidor, usar atributos `data-*`
4. Incluir mediante `<script src="..."></script>` en la vista o layout apropiado

## Estructura de carpetas

```
src/main/webapp/
├── js/
│   ├── app.js           # Base de la aplicación
│   └── modal.js         # Modal de confirmación
├── css/
│   ├── style.css        # Estilos generales
│   └── admin.css        # Estilos del layout admin
└── WEB-INF/
    ├── layouts/
    │   └── admin-layout.jsp
    └── views/
        ├── persons-content.jsp
        ├── person-form-content.jsp
        └── home-content.jsp
```
