<%@ page contentType="text/html;charset=UTF-8" %>
<%
    String currentPage = request.getAttribute("currentPage") != null ? (String) request.getAttribute("currentPage") : "inicio";
    String contentPage = request.getAttribute("contentPage") != null ? (String) request.getAttribute("contentPage") : "/WEB-INF/views/home-content.jsp";
    String pageTitle = request.getAttribute("pageTitle") != null ? (String) request.getAttribute("pageTitle") : "Panel Administrativo";
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title><%= pageTitle %></title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css" />
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/admin.css" />
</head>
<body>
<div class="admin-layout">
    <!-- Header -->
    <header class="admin-header">
        <div class="header-content">
            <div class="logo">
                <h1>Sistema de Gestión</h1>
            </div>
            <nav class="header-nav">
                <a href="<%= request.getContextPath() %>/">Panel Principal</a>
                <a href="#">Perfil</a>
                <a href="#">Ayuda</a>
            </nav>
        </div>
    </header>

    <!-- Contenedor principal -->
    <div class="admin-body">
        <!-- Sidebar -->
        <aside class="admin-sidebar">
            <nav class="sidebar-nav">
                <ul>
                    <li>
                        <a href="<%= request.getContextPath() %>/" 
                           class="<%= currentPage.equals("inicio") ? "active" : "" %>">
                            📊 Inicio
                        </a>
                    </li>
                    <li>
                        <a href="<%= request.getContextPath() %>/persons" 
                           class="<%= currentPage.equals("persons") ? "active" : "" %>">
                            👥 Personas
                        </a>
                    </li>
                </ul>
            </nav>
        </aside>

        <!-- Main content -->
        <main class="admin-main">
            <jsp:include page="<%= contentPage %>" />
        </main>
    </div>

    <!-- Footer -->
    <footer class="admin-footer">
        <p>&copy; 2026 Demo CRUD. Todos los derechos reservados.</p>
    </footer>
</div>

<!-- Scripts -->
<script src="<%= request.getContextPath() %>/js/app.js"></script>
</body>
</html>
