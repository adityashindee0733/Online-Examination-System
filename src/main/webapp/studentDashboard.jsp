
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    if(session.getAttribute("studentId") == null) {
        response.sendRedirect("studentLogin.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Student Dashboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">
</head>

<body class="bg-light">

<nav class="navbar navbar-dark bg-primary">
    <div class="container">
        <span class="navbar-brand">Student Dashboard</span>

        <a href="studentLogout" class="btn btn-light">
            Logout
        </a>
    </div>
</nav>

<div class="container mt-5">

    <h2>Welcome, <%= session.getAttribute("studentName") %>!</h2>

    <p>Welcome to the Online Examination System.</p>

    <div class="card p-4 mt-4">
        <h4>Online Examination</h4>
        <p>Attempt your available examination.</p>

        <a href="startExam" class="btn btn-primary">
            Start Exam
        </a>
    </div>

    <div class="card p-4 mt-3">
        <h4>My Results</h4>
        <p>View your examination results.</p>

        <a href="myResults" class="btn btn-success">
            View My Results
        </a>
    </div>

</div>

</body>
</html>
