<%@ page import="java.sql.*, com.library.DBConnection" %>
<!DOCTYPE html>
<html>
<head><link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css"></head>
<body class="container mt-5">
    <h3>Available Courses</h3>
    <a href="student_dashboard.jsp" class="btn btn-secondary mb-3">Back</a>
    <table class="table table-bordered table-striped">
        <thead><tr><th>Course</th><th>Instructor</th><th>Duration</th><th>Seats</th><th>Action</th></tr></thead>
        <tbody>
            <%
                try {
                    Connection con = DBConnection.getConnection();
                    ResultSet rs = con.prepareStatement("SELECT * FROM courses").executeQuery();
                    while(rs.next()) {
                        int available = rs.getInt("available_seats");
            %>
            <tr>
                <td><%= rs.getString("course_name") %></td>
                <td><%= rs.getString("instructor") %></td>
                <td><%= rs.getString("duration") %></td>
                <td><%= available %></td>
                <td>
                    <% if(available > 0) { %>
                        <form action="enroll_process.jsp" method="post">
                            <input type="hidden" name="course_id" value="<%= rs.getInt("course_id") %>">
                            <button type="submit" class="btn btn-success btn-sm">Enroll Now</button>
                        </form>
                    <% } else { %>
                        <span class="text-danger">Full</span>
                    <% } %>
                </td>
            </tr>
            <% } } catch(Exception e) { e.printStackTrace(); } %>
        </tbody>
    </table>
</body>
</html>