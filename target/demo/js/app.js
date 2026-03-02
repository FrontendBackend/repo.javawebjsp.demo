/**
 * app.js - Punto de entrada principal para la lógica de la aplicación
 * Contiene funciones globales y punto de coordinación para otros módulos
 */
(function() {
    'use strict';

    // Namespace global de la aplicación
    window.APP = window.APP || {};

    /**
     * Inicializa la aplicación
     */
    APP.init = function() {
        console.log('APP initialized');
        // Aquí se pueden añadir inicializaciones globales
    };

    /**
     * Muestra un mensaje de notificación
     * @param {string} message - Mensaje a mostrar
     * @param {string} type - Tipo de notificación: 'success', 'error', 'info', 'warning'
     */
    APP.notify = function(message, type) {
        type = type || 'info';
        const notifyEl = document.createElement('div');
        notifyEl.className = 'notification notification-' + type;
        notifyEl.textContent = message;
        notifyEl.style.cssText = 'position:fixed; top:20px; right:20px; z-index:10000; padding:12px 16px; border-radius:6px; background:#333; color:#fff; font-size:0.95rem; box-shadow: 0 2px 8px rgba(0,0,0,0.2);';
        if (type === 'success') notifyEl.style.background = '#10b981';
        if (type === 'error') notifyEl.style.background = '#ef4444';
        if (type === 'warning') notifyEl.style.background = '#f59e0b';
        document.body.appendChild(notifyEl);
        setTimeout(function() {
            notifyEl.remove();
        }, 3000);
    };

    /**
     * Utilidad para hacer peticiones AJAX
     * @param {string} url - URL a llamar
     * @param {string} method - GET, POST, PUT, DELETE
     * @param {object} data - Datos a enviar (opcional)
     * @param {function} callback - Callback al completar
     */
    APP.request = function(url, method, data, callback) {
        const xhr = new XMLHttpRequest();
        xhr.open(method, url, true);
        xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
        xhr.onload = function() {
            if (callback) {
                callback(xhr.status === 200 ? null : new Error('Request failed'), xhr);
            }
        };
        xhr.onerror = function() {
            if (callback) callback(new Error('Network error'), null);
        };
        xhr.send(data ? new URLSearchParams(data).toString() : null);
    };

    // Inicializar cuando el DOM esté listo
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', APP.init);
    } else {
        APP.init();
    }
})();
