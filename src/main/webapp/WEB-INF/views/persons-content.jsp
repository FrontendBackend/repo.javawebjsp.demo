<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.example.demo.Person" %>
<%
    List<Person> persons = (List<Person>) request.getAttribute("persons");
%>

<div class="content-header">
    <h2>Gestión de Personas</h2>
    <a class="button" href="<%= request.getContextPath() %>/persons?action=new">+ Nueva Persona</a>
</div>

<div class="table-wrapper">
    <table class="persons">
        <thead>
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Email</th>
                <th>Edad</th>
                <th>Acciones</th>
            </tr>
        </thead>
        <tbody>
            <% if (persons != null && !persons.isEmpty()) {
                for (Person p : persons) { %>
                <tr>
                    <td><%= p.getId() %></td>
                    <td><%= p.getName() %></td>
                    <td><%= p.getEmail() %></td>
                    <td><%= p.getAge() %></td>
                    <td>
                        <span class="table-actions">
                            <a href="<%= request.getContextPath() %>/persons?action=edit&id=<%= p.getId() %>">Editar</a>
                            |
                            <a href="<%= request.getContextPath() %>/persons?action=view&id=<%= p.getId() %>">Leer</a>
                            |
                            <button type="button" class="delete-btn" data-id="<%= p.getId() %>">Eliminar</button>
                        </span>
                    </td>
                </tr>
            <%  }
            } else { %>
                <tr>
                    <td colspan="5" style="text-align:center; padding:20px; color:#6b7280;">
                        No hay personas registradas. <a href="<%= request.getContextPath() %>/persons?action=new">Crear una nueva</a>
                    </td>
                </tr>
            <% } %>
        </tbody>
    </table>
</div>

<!-- Confirmación modal -->
<div id="confirmModal" class="modal" aria-hidden="true" data-context-path="<%= request.getContextPath() %>">
  <div class="modal-content">
    <h3>Confirmar eliminación</h3>
    <p>¿Estás seguro de que quieres eliminar esta persona?</p>
    <div style="text-align:right; margin-top:12px;">
      <button id="cancelBtn" class="button secondary" type="button">Cancelar</button>
      <button id="confirmBtn" class="button" type="button">Eliminar</button>
    </div>
  </div>
</div>

<script src="<%= request.getContextPath() %>/js/modal.js"></script>
