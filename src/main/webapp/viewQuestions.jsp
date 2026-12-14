
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>
<head>
    <title>View Questions</title>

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
            margin-top: 40px;
            box-shadow: 0 4px 15px #ccc;
        }
    </style>
</head>

<body>

<div class="container">

    <h2 class="text-center mb-4">All Examination Questions</h2>

    <div class="table-responsive">

        <table class="table table-bordered table-striped">

            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Question</th>
                    <th>Option A</th>
                    <th>Option B</th>
                    <th>Option C</th>
                    <th>Option D</th>
                    <th>Correct</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>

            <%
                List<String[]> questions =
                    (List<String[]>) request.getAttribute("questions");

                if(questions != null && !questions.isEmpty()) {
                    for(String[] q : questions) {
            %>

                <tr>
                    <td><%= q[0] %></td>
                    <td><%= q[1] %></td>
                    <td><%= q[2] %></td>
                    <td><%= q[3] %></td>
                    <td><%= q[4] %></td>
                    <td><%= q[5] %></td>
                    <td><%= q[6] %></td>

                    <td>
                        <a href="deleteQuestion?id=<%= q[0] %>"
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('Are you sure you want to delete this question?')">
                            Delete
                        </a>
                    </td>
                </tr>

            <%
                    }
                } else {
            %>

                <tr>
                    <td colspan="8" class="text-center">
                        No Questions Found!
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
