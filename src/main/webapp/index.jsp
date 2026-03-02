<%@ page contentType="text/html;charset=UTF-8" %>
<%
    request.setAttribute("contentPage", "/WEB-INF/views/home-content.jsp");
    request.setAttribute("currentPage", "inicio");
    request.setAttribute("pageTitle", "Panel Principal");
%>
<jsp:forward page="/WEB-INF/layouts/admin-layout.jsp" />