
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    if(session.getAttribute("studentId") == null) {
        response.sendRedirect("studentLogin.jsp");
        return;
    }

    String score = request.getParameter("score");
    String total = request.getParameter("total");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Exam Result</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">

    <style>
        body {
            background: #f1f5f9;
        }

        .result-box {
            width: 450px;
            margin: 100px auto;
            padding: 35px;
            background: white;
            border-radius: 12px;
            text-align: center;
            box-shadow: 0 4px 15px #ccc;
        }
    </style>
</head>

<body>

<div class="result-box">

    <h2 class="text-success mb-4">Exam Submitted!</h2>

    <h4>Congratulations, <%= session.getAttribute("studentName") %>!</h4>

    <hr>

    <h3>Your Score</h3>

    <h1 class="text-primary">
        <%= score %> / <%= total %>
    </h1>

    <p>Thank you for attending the examination.</p>

    <a href="studentDashboard.jsp" class="btn btn-primary w-100 mt-3">
        Back to Dashboard
    </a>

    <a href="studentLogout" class="btn btn-secondary w-100 mt-2">
        Logout
    </a>

</div>

</body>
</html>
