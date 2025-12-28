<%@ page import="com.library.DBConnection" %>
<!DOCTYPE html>
<html>
<head><link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css"></head>
<body class="container mt-5">
    <h3>Add New Course</h3>
    <form action="add_course_process.jsp" method="post" class="w-50">
        <input type="text" name="course_name" class="form-control mb-2" placeholder="Course Name" required>
        <input type="text" name="instructor" class="form-control mb-2" placeholder="Instructor Name" required>
        <input type="text" name="duration" class="form-control mb-2" placeholder="Duration (e.g. 6 Weeks)">
        <input type="number" name="total_seats" class="form-control mb-2" placeholder="Total Seats" required>
        <button type="submit" class="btn btn-primary">Add Course</button>
        <a href="admin_dashboard.jsp" class="btn btn-secondary">Cancel</a>
    </form>
</body>
</html>