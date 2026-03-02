<%@ page contentType="text/html;charset=UTF-8" %>

<div class="content-header">
    <h2>Panel Principal</h2>
</div>

<div class="home-content">
    <div class="welcome-box">
        <h3>Bienvenido al Sistema de Gestión</h3>
        <p>Fecha actual: <%= new java.util.Date() %></p>
        <p>Este es un panel administrativo básico para gestionar personas en la base de datos PostgreSQL.</p>
    </div>

    <div class="modules-grid">
        <div class="module-card">
            <div class="module-icon">👥</div>
            <h4>Gestión de Personas</h4>
            <p>Administra el registro completo de personas: crear, listar, editar y eliminar.</p>
            <a class="button" href="<%= request.getContextPath() %>/persons">Ir a Personas</a>
        </div>
    </div>
</div>
