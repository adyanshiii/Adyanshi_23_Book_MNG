<%@ page import="java.sql.*, com.library.DBConnection" %>
<%
    String name = request.getParameter("course_name");
    String instructor = request.getParameter("instructor");
    String duration = request.getParameter("duration");
    int seats = Integer.parseInt(request.getParameter("total_seats"));

    try {
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement("INSERT INTO courses(course_name, instructor, duration, total_seats, available_seats) VALUES(?,?,?,?,?)");
        ps.setString(1, name);
        ps.setString(2, instructor);
        ps.setString(3, duration);
        ps.setInt(4, seats);
        ps.setInt(5, seats); // Available starts same as Total

        ps.executeUpdate();
        response.sendRedirect("view_courses.jsp");
    } catch(Exception e) { e.printStackTrace(); }
%>