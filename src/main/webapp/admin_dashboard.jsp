<%
    if(session.getAttribute("userObj") == null){
        response.sendRedirect("index.jsp");
    }
%>
<!DOCTYPE html>
<html>
<head><title>Course Admin Dashboard</title>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
</head>
<body>
    <nav class="navbar navbar-dark bg-dark justify-content-between">
        <span class="navbar-brand mb-0 h1">Course Management Dashboard</span>
        <a href="index.jsp" class="btn btn-danger btn-sm">Logout</a>
    </nav>

    <div class="container mt-5">
        <div class="row">
            <div class="col-md-4">
                <div class="card text-center p-4">
                    <h4>Add Course</h4>
                    <p>Create new courses.</p>
                    <a href="add_course.jsp" class="btn btn-success">Open</a>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card text-center p-4">
                    <h4>View Courses</h4>
                    <p>Check course list & seats.</p>
                    <a href="view_courses.jsp" class="btn btn-primary">Open</a>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card text-center p-4 border-warning">
                    <h4>Approve Enrollments</h4>
                    <p>Accept student requests.</p>
                    <a href="admin_enrollments.jsp" class="btn btn-warning">View Pending</a>
                </div>
            </div>

            </div>
    </div>
</body>
</html>