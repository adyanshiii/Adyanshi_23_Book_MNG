<%@ page import="java.sql.*, com.library.DBConnection" %>
<%
    int enrollId = Integer.parseInt(request.getParameter("enrollment_id"));
    int courseId = Integer.parseInt(request.getParameter("course_id"));

    try {
        Connection con = DBConnection.getConnection();

        // 1. Update status to 'enrolled'
        PreparedStatement ps = con.prepareStatement("UPDATE enrollments SET status='enrolled' WHERE enrollment_id=?");
        ps.setInt(1, enrollId);
        ps.executeUpdate();

        // 2. Decrease Seat Count
        PreparedStatement ps2 = con.prepareStatement("UPDATE courses SET available_seats = available_seats - 1 WHERE course_id=?");
        ps2.setInt(1, courseId);
        ps2.executeUpdate();

        response.sendRedirect("admin_enrollments.jsp");
    } catch(Exception e) { e.printStackTrace(); }
%>