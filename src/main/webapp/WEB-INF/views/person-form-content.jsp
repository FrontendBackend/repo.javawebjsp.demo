<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.example.demo.Person" %>
<%
    Person person = (Person) request.getAttribute("person");
    if (person == null) person = new Person();
    boolean readOnly = request.getAttribute("readOnly") != null && (Boolean) request.getAttribute("readOnly");
%>

<div class="content-header">
    <h2><%= readOnly ? "Ver" : ((person.getId() > 0) ? "Editar" : "Crear") %> Persona</h2>
</div>
<% if (readOnly) { %>
    <div class="person-read">
        <div class="form-group"><label>Nombre:</label><div><%= person.getName() %></div></div>
        <div class="form-group"><label>Email:</label><div><%= person.getEmail() %></div></div>
        <div class="form-group"><label>Edad:</label><div><%= person.getAge() %></div></div>
        <div class="form-actions">
            <a class="button secondary" href="<%= request.getContextPath() %>/persons">Volver</a>
        </div>
    </div>
<% } else { %>
    <form class="person-form" action="<%= request.getContextPath() %>/persons" method="post">
        <input type="hidden" name="id" value="<%= person.getId() %>" />
        
        <div class="form-group">
            <label for="name">Nombre:</label>
            <input type="text" id="name" name="name" value="<%= person.getName() == null ? "" : person.getName() %>" required />
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<%= person.getEmail() == null ? "" : person.getEmail() %>" required />
        </div>
        
        <div class="form-group">
            <label for="age">Edad:</label>
            <input type="number" id="age" name="age" value="<%= person.getAge() %>" min="0" max="150" />
        </div>
        
        <div class="form-actions">
            <button type="submit" class="button">Guardar</button>
            <a class="button secondary" href="<%= request.getContextPath() %>/persons">Cancelar</a>
        </div>
    </form>
<% } %>
