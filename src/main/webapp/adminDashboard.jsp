
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    if(session.getAttribute("admin") == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">
</head>

<body class="bg-light">

<nav class="navbar navbar-dark bg-primary">
    <div class="container">
        <span class="navbar-brand">Admin Dashboard</span>
        <a href="adminLogout" class="btn btn-light">Logout</a>
    </div>
</nav>

<div class="container mt-5">

    <h2>Welcome Admin!</h2>

    <p>Manage your Online Examination System.</p>

    <div class="card p-4 mt-4">
        <h4>Question Management</h4>
        <p>Add and manage examination questions.</p>
        <a href="addQuestion.jsp" class="btn btn-primary">
            Manage Questions
        </a>
        <a href="viewQuestions" class="btn btn-success mt-2">
    View All Questions
</a>
    </div>

    <div class="card p-4 mt-3">
        <h4>Student Results</h4>
        <p>View examination results of students.</p>
        <a href="viewResults" class="btn btn-success">
            View Results
        </a>
    </div>

</div>

</body>
</html>
