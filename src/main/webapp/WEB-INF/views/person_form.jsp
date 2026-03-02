<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.example.demo.Person" %>
<%
    Person person = (Person) request.getAttribute("person");
    if (person == null) person = new Person();
%>
<html>
<head>
    <title><%= (person.getId() > 0) ? "Editar" : "Crear" %> Persona</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css" />
</head>
<body>
<div class="container">
<header><h1><%= (person.getId() > 0) ? "Editar" : "Crear" %> Persona</h1></header>
<form class="person-form" action="<%= request.getContextPath() %>/persons" method="post">
    <input type="hidden" name="id" value="<%= person.getId() %>" />
    <div>
        <label>Nombre:</label>
        <input type="text" name="name" value="<%= person.getName() == null ? "" : person.getName() %>" />
    </div>
    <div>
        <label>Email:</label>
        <input type="text" name="email" value="<%= person.getEmail() == null ? "" : person.getEmail() %>" />
    </div>
    <div>
        <label>Edad:</label>
        <input type="number" name="age" value="<%= person.getAge() %>" />
    </div>
    <div class="form-actions">
        <button type="submit">Guardar</button>
        <a class="button secondary" href="<%= request.getContextPath() %>/persons">Cancelar</a>
    </div>
</form>
</div>
</body>
</html>
