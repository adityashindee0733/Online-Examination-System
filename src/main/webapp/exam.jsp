
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>

<%
    if(session.getAttribute("studentId") == null) {
        response.sendRedirect("studentLogin.jsp");
        return;
    }

    List<String[]> questions =
        (List<String[]>) request.getAttribute("questions");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Online Examination</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">

    <style>
        body {
            background: #f1f5f9;
        }

        .question-box {
            background: white;
            padding: 20px;
            margin-bottom: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 8px #ccc;
        }
    </style>
</head>

<body>

<div class="container mt-4 mb-5">

    <h2 class="text-center mb-4">Online Examination</h2>

    <h5>Student: <%= session.getAttribute("studentName") %></h5>

    <hr>

    <% if(questions != null && !questions.isEmpty()) { %>

    <form action="submitExam" method="post">

        <% int i = 1;

           for(String[] q : questions) {
        %>

        <div class="question-box">

            <h5>
                Q<%= i++ %>. <%= q[1] %>
            </h5>

            <div class="form-check mt-3">
                <input type="radio" class="form-check-input"
                name="answer_<%= q[0] %>" value="A">
                <label class="form-check-label"><%= q[2] %></label>
            </div>

            <div class="form-check">
                <input type="radio" class="form-check-input"
                name="answer_<%= q[0] %>" value="B">
                <label class="form-check-label"><%= q[3] %></label>
            </div>

            <div class="form-check">
                <input type="radio" class="form-check-input"
                name="answer_<%= q[0] %>" value="C">
                <label class="form-check-label"><%= q[4] %></label>
            </div>

            <div class="form-check">
                <input type="radio" class="form-check-input"
                name="answer_<%= q[0] %>" value="D">
                <label class="form-check-label"><%= q[5] %></label>
            </div>

        </div>

        <% } %>

        <button type="submit" class="btn btn-success w-100">
            Submit Exam
        </button>

    </form>

    <% } else { %>

        <div class="alert alert-warning text-center">
            No Questions Available!
        </div>

    <% } %>

    <a href="studentDashboard.jsp" class="btn btn-secondary mt-3">
        Back to Dashboard
    </a>

</div>

</body>
</html>
