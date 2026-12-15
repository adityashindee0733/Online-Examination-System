
<%@ page import="java.util.List" %>

<%
    if (session.getAttribute("studentId") == null) {
        response.sendRedirect("studentLogin.jsp");
        return;
    }

    List<String[]> results =
        (List<String[]>) request.getAttribute("results");
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Examination Results</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f2f2f2;
            text-align: center;
            padding: 30px;
        }

        h2 {
            margin-bottom: 30px;
        }

        table {
            margin: 25px auto;
            border-collapse: collapse;
            width: 85%;
            background: white;
        }

        th, td {
            padding: 15px;
            border: 1px solid #ccc;
        }

        th {
            background: #333;
            color: white;
        }

        tr:hover {
            background: #f5f5f5;
        }

        .view-btn {
            background: #007bff;
            color: white;
            padding: 8px 15px;
            text-decoration: none;
            border-radius: 5px;
        }

        .view-btn:hover {
            background: #0056b3;
        }

        .back-btn {
            display: inline-block;
            margin-top: 30px;
            color: blue;
            text-decoration: none;
            font-size: 18px;
        }
    </style>
</head>

<body>

    <h2>My Examination Results</h2>

    <% if (results != null && !results.isEmpty()) { %>

        <table>

            <tr>
                <th>Result ID</th>
                <th>Score</th>
                <th>Total Questions</th>
                <th>Submitted At</th>
                <th>Action</th>
            </tr>

            <% for (String[] r : results) { %>

                <tr>
                    <td><%= r[0] %></td>

                    <td><%= r[1] %></td>

                    <td><%= r[2] %></td>

                    <td><%= r[3] %></td>

                    <td>
                        <a class="view-btn"
                           href="resultDetails?resultId=<%= r[0] %>">
                            View Details
                        </a>
                    </td>
                </tr>

            <% } %>

        </table>

    <% } else { %>

        <h3>No Results Found!</h3>

    <% } %>

    <a class="back-btn" href="studentDashboard.jsp">
        Back to Dashboard
    </a>

</body>
</html>
