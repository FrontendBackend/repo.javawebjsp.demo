/**
 * Modal de confirmación para eliminar
 * Maneja la lógica del modal de confirmación antes de eliminar una persona
 */
(function() {
    'use strict';

    const modal = document.getElementById('confirmModal');
    if (!modal) return; // exit if modal not present

    const confirmBtn = document.getElementById('confirmBtn');
    const cancelBtn = document.getElementById('cancelBtn');
    const contextPath = modal.getAttribute('data-context-path') || '';
    let deleteId = null;

    /**
     * Muestra el modal de confirmación
     * @param {number} id - ID de la persona a eliminar
     */
    function showModal(id) {
        deleteId = id;
        modal.style.display = 'flex';
        modal.setAttribute('aria-hidden', 'false');
        confirmBtn.focus();
    }

    /**
     * Oculta el modal de confirmación
     */
    function hideModal() {
        deleteId = null;
        modal.style.display = 'none';
        modal.setAttribute('aria-hidden', 'true');
    }

    // Asignar eventos a botones de eliminar
    document.querySelectorAll('.delete-btn').forEach(function(btn) {
        btn.addEventListener('click', function() {
            const id = this.getAttribute('data-id');
            showModal(id);
        });
    });

    // Botón cancelar
    cancelBtn.addEventListener('click', hideModal);

    // Cerrar modal al hacer click fuera del contenido
    modal.addEventListener('click', function(e) {
        if (e.target === modal) hideModal();
    });

    // Botón confirmar eliminación
    confirmBtn.addEventListener('click', function() {
        if (!deleteId) return hideModal();
        const url = contextPath + '/persons?action=delete&id=' + encodeURIComponent(deleteId);
        window.location.href = url;
    });

    // Cerrar modal con tecla Escape
    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape') hideModal();
    });
})();
