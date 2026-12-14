
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>
<head>
    <title>Student Results</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">

    <style>
        body {
            background: #f1f5f9;
        }

        .container {
            background: white;
            padding: 25px;
            border-radius: 12px;
            margin-top: 50px;
            box-shadow: 0 4px 15px #ccc;
        }
    </style>
</head>

<body>

<div class="container">

    <h2 class="text-center mb-4">Student Examination Results</h2>

    <div class="table-responsive">

        <table class="table table-bordered table-striped">

            <thead class="table-dark">
                <tr>
                    <th>Result ID</th>
                    <th>Student Name</th>
                    <th>Email</th>
                    <th>Score</th>
                    <th>Total Questions</th>
                    <th>Submitted At</th>
                </tr>
            </thead>

            <tbody>

            <%
                List<String[]> results =
                    (List<String[]>) request.getAttribute("results");

                if(results != null && !results.isEmpty()) {
                    for(String[] r : results) {
            %>

                <tr>
                    <td><%= r[0] %></td>
                    <td><%= r[1] %></td>
                    <td><%= r[2] %></td>
                    <td><%= r[3] %></td>
                    <td><%= r[4] %></td>
                    <td><%= r[5] %></td>
                </tr>

            <%
                    }
                } else {
            %>

                <tr>
                    <td colspan="6" class="text-center">
                        No Student Results Found!
                    </td>
                </tr>

            <% } %>

            </tbody>

        </table>

    </div>

    <a href="adminDashboard.jsp" class="btn btn-secondary">
        Back to Dashboard
    </a>

</div>

</body>
</html>
