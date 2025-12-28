<%@ page import="java.sql.*, com.library.DBConnection" %>
<%
    int courseId = Integer.parseInt(request.getParameter("course_id"));
    int userId = (Integer)session.getAttribute("userId");

    try {
        Connection con = DBConnection.getConnection();
        // Check duplicate
        PreparedStatement check = con.prepareStatement("SELECT * FROM enrollments WHERE course_id=? AND user_id=?");
        check.setInt(1, courseId);
        check.setInt(2, userId);

        if(check.executeQuery().next()) {
             out.println("<script>alert('Already applied for this course.'); window.location='student_view_courses.jsp';</script>");
        } else {
            // Insert as 'pending'
            PreparedStatement ps = con.prepareStatement("INSERT INTO enrollments(course_id, user_id, enroll_date, status) VALUES(?,?,CURDATE(),'pending')");
            ps.setInt(1, courseId);
            ps.setInt(2, userId);
            ps.executeUpdate();

            out.println("<script>alert('Enrollment Request Sent!'); window.location='student_view_courses.jsp';</script>");
        }
    } catch(Exception e) { e.printStackTrace(); }
%>