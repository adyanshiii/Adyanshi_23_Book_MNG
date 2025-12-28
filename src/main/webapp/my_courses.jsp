<%@ page import="java.sql.*, com.library.DBConnection" %>
<% int userId = (Integer)session.getAttribute("userId"); %>
<!DOCTYPE html>
<html>
<head><link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css"></head>
<body class="container mt-5">
    <h3>My Enrollments</h3>
    <a href="student_dashboard.jsp" class="btn btn-secondary mb-3">Back</a>
    <table class="table table-striped">
        <thead><tr><th>Course ID</th><th>Date</th><th>Status</th></tr></thead>
        <tbody>
            <%
                try {
                    Connection con = DBConnection.getConnection();
                    PreparedStatement ps = con.prepareStatement("SELECT * FROM enrollments WHERE user_id=?");
                    ps.setInt(1, userId);
                    ResultSet rs = ps.executeQuery();
                    while(rs.next()) {
                        String status = rs.getString("status");
            %>
            <tr>
                <td><%= rs.getInt("course_id") %></td>
                <td><%= rs.getDate("enroll_date") %></td>
                <td>
                    <span class="badge <%= status.equals("enrolled") ? "badge-success" : "badge-warning" %>">
                        <%= status.toUpperCase() %>
                    </span>
                </td>
            </tr>
            <% } } catch(Exception e) { e.printStackTrace(); } %>
        </tbody>
    </table>
</body>
</html>