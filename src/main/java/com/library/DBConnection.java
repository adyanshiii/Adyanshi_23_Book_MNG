package com.library; // You can keep the package name or change to com.course
import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            // Connect to course_db
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/course_db", "root", "admin");
        } catch (Exception e) { e.printStackTrace(); }
        return con;
    }
}