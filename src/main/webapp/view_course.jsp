<%@ page import="java.sql.*, com.library.DBConnection" %>
<!DOCTYPE html>
<html>
<head><link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css"></head>
<body class="container mt-5">
    <h3>Course List</h3>
    <a href="admin_dashboard.jsp" class="btn btn-secondary mb-3">Back</a>
    <table class="table table-bordered">
        <thead class="thead-dark"><tr><th>ID</th><th>Course</th><th>Instructor</th><th>Seats Available</th></tr></thead>
        <tbody>
            <%
                try {
                    Connection con = DBConnection.getConnection();
                    ResultSet rs = con.prepareStatement("SELECT * FROM courses").executeQuery();
                    while(rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("course_id") %></td>
                <td><%= rs.getString("course_name") %></td>
                <td><%= rs.getString("instructor") %></td>
                <td style="font-weight:bold; color:<%= rs.getInt("available_seats")>0?"green":"red" %>">
                    <%= rs.getInt("available_seats") %>
                </td>
            </tr>
            <%
                    }
                } catch(Exception e) { e.printStackTrace(); }
            %>
        </tbody>
    </table>
</body>
</html>