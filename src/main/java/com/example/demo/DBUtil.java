package com.example.demo;

import javax.servlet.ServletContext;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBUtil {
    private static String url;
    private static String user;
    private static String password;

    public static void init(ServletContext ctx) {
        url = ctx.getInitParameter("jdbcUrl");
        user = ctx.getInitParameter("jdbcUser");
        password = ctx.getInitParameter("jdbcPassword");
        if (url == null || user == null) {
            throw new RuntimeException("JDBC parameters not configured in web.xml: jdbcUrl/jdbcUser/jdbcPassword");
        }
        try {
            Class.forName("org.postgresql.Driver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("PostgreSQL driver not found", e);
        }
    }

    public static Connection getConnection() throws SQLException {
        if (url == null) throw new SQLException("JDBC url is null; DBUtil not initialized");
        return DriverManager.getConnection(url, user, password);
    }
}