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
    <title>My Results</title>

    <style>
        body {
            font-family: Arial;
            background: #f2f2f2;
            text-align: center;
            padding: 30px;
        }

        table {
            margin: 25px auto;
            border-collapse: collapse;
            width: 80%;
            background: white;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ccc;
        }

        th {
            background: #333;
            color: white;
        }

        a {
            text-decoration: none;
            color: blue;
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
            </tr>

            <% for (String[] r : results) { %>
                <tr>
                    <td><%= r[0] %></td>
                    <td><%= r[1] %></td>
                    <td><%= r[2] %></td>
                    <td><%= r[3] %></td>
                </tr>
            <% } %>

        </table>

    <% } else { %>

        <h3>No Results Found!</h3>

    <% } %>

    <br>
    <a href="studentDashboard.jsp">Back to Dashboard</a>

</body>
</html>