package com.example.demo;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class PersonServlet extends HttpServlet {
    private PersonDAO dao = PersonDAO.getInstance();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null || action.equals("list")) {
            req.setAttribute("persons", dao.list());
            req.setAttribute("contentPage", "/WEB-INF/views/persons-content.jsp");
            req.setAttribute("currentPage", "persons");
            req.setAttribute("pageTitle", "Gestión de Personas");
            req.getRequestDispatcher("/WEB-INF/layouts/admin-layout.jsp").forward(req, resp);
            return;
        }

        if (action.equals("new")) {
            req.setAttribute("person", new Person());
            req.setAttribute("contentPage", "/WEB-INF/views/person-form-content.jsp");
            req.setAttribute("currentPage", "persons");
            req.setAttribute("pageTitle", "Crear Persona");
            req.getRequestDispatcher("/WEB-INF/layouts/admin-layout.jsp").forward(req, resp);
            return;
        }

        if (action.equals("edit")) {
            String idS = req.getParameter("id");
            int id = Integer.parseInt(idS);
            Person p = dao.get(id);
            req.setAttribute("person", p);
            req.setAttribute("contentPage", "/WEB-INF/views/person-form-content.jsp");
            req.setAttribute("currentPage", "persons");
            req.setAttribute("pageTitle", "Editar Persona");
            req.getRequestDispatcher("/WEB-INF/layouts/admin-layout.jsp").forward(req, resp);
            return;
        }

        if (action.equals("view")) {
            String idS = req.getParameter("id");
            int id = Integer.parseInt(idS);
            Person p = dao.get(id);
            req.setAttribute("person", p);
            req.setAttribute("contentPage", "/WEB-INF/views/person-form-content.jsp");
            req.setAttribute("currentPage", "persons");
            req.setAttribute("pageTitle", "Ver Persona");
            req.setAttribute("readOnly", Boolean.TRUE);
            req.getRequestDispatcher("/WEB-INF/layouts/admin-layout.jsp").forward(req, resp);
            return;
        }

        if (action.equals("delete")) {
            String idS = req.getParameter("id");
            int id = Integer.parseInt(idS);
            dao.delete(id);
            resp.sendRedirect(req.getContextPath() + "/persons");
            return;
        }
        // default list
        resp.sendRedirect(req.getContextPath() + "/persons");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String idS = req.getParameter("id");
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String ageS = req.getParameter("age");
        int age = 0;
        try { age = Integer.parseInt(ageS); } catch (Exception e) { }

        if (idS == null || idS.isEmpty()) {
            Person p = new Person(0, name, email, age);
            dao.save(p);
        } else {
            int id = Integer.parseInt(idS);
            Person p = new Person(id, name, email, age);
            dao.save(p);
        }

        resp.sendRedirect(req.getContextPath() + "/persons");
    }
}
