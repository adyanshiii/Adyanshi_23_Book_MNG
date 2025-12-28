<%@ page import="java.sql.*, com.library.DBConnection" %>
<!DOCTYPE html>
<html>
<head><title>Approve Enrollments</title>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css"></head>
<body class="container mt-5">
    <h3>Pending Enrollments</h3>
    <a href="admin_dashboard.jsp" class="btn btn-secondary mb-3">Back</a>
    <table class="table">
        <thead class="thead-dark"><tr><th>User ID</th><th>Course ID</th><th>Date</th><th>Action</th></tr></thead>
        <tbody>
            <%
                try {
                    Connection con = DBConnection.getConnection();
                    PreparedStatement ps = con.prepareStatement("SELECT * FROM enrollments WHERE status='pending'");
                    ResultSet rs = ps.executeQuery();
                    while(rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("user_id") %></td>
                <td><%= rs.getInt("course_id") %></td>
                <td><%= rs.getDate("enroll_date") %></td>
                <td>
                    <form action="approve_enrollment.jsp" method="post">
                        <input type="hidden" name="enrollment_id" value="<%= rs.getInt("enrollment_id") %>">
                        <input type="hidden" name="course_id" value="<%= rs.getInt("course_id") %>">
                        <button type="submit" class="btn btn-success btn-sm">Approve</button>
                    </form>
                </td>
            </tr>
            <% } } catch(Exception e) { e.printStackTrace(); } %>
        </tbody>
    </table>
</body>
</html>