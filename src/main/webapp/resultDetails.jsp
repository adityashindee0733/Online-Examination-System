
<%@ page import="java.util.List" %>

<%
    if (session.getAttribute("studentId") == null) {
        response.sendRedirect("studentLogin.jsp");
        return;
    }

    List<String[]> answers =
        (List<String[]>) request.getAttribute("answers");

    String resultId = String.valueOf(request.getAttribute("resultId"));
%>

<!DOCTYPE html>
<html>
<head>
    <title>Exam Result Details</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f2f2f2;
            padding: 30px;
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
        }

        .question-box {
            background: white;
            padding: 20px;
            margin: 20px auto;
            width: 75%;
            border-radius: 10px;
            box-shadow: 0 3px 10px #ccc;
        }

        .option {
            padding: 12px;
            margin: 8px 0;
            border-radius: 5px;
            background: #f5f5f5;
        }

        .correct {
            background: #d4edda;
            color: #155724;
            border: 1px solid #28a745;
        }

        .wrong {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #dc3545;
        }

        .back-btn {
            display: block;
            width: 160px;
            margin: 30px auto;
            padding: 12px;
            text-align: center;
            background: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
    </style>
</head>

<body>

    <h2>Examination Result Details</h2>

    <% if (answers != null && !answers.isEmpty()) { %>

        <% for (String[] a : answers) {

            String selected = a[6];
            String correct = a[7];

            boolean isCorrect =
                "true".equalsIgnoreCase(a[8]) ||
                "1".equals(a[8]);

        %>

            <div class="question-box">

                <h3>
                    Question <%= a[0] %>: <%= a[1] %>
                </h3>

                <div class="option
                    <%= "A".equals(correct) ? "correct" : "" %>
                    <%= "A".equals(selected) && !isCorrect ? "wrong" : "" %>">
                    A. <%= a[2] %>
                    <% if ("A".equals(selected)) { %>
                        (Your Answer)
                    <% } %>
                    <% if ("A".equals(correct)) { %>
                        (Correct Answer)
                    <% } %>
                </div>

                <div class="option
                    <%= "B".equals(correct) ? "correct" : "" %>
                    <%= "B".equals(selected) && !isCorrect ? "wrong" : "" %>">
                    B. <%= a[3] %>
                    <% if ("B".equals(selected)) { %>
                        (Your Answer)
                    <% } %>
                    <% if ("B".equals(correct)) { %>
                        (Correct Answer)
                    <% } %>
                </div>

                <div class="option
                    <%= "C".equals(correct) ? "correct" : "" %>
                    <%= "C".equals(selected) && !isCorrect ? "wrong" : "" %>">
                    C. <%= a[4] %>
                    <% if ("C".equals(selected)) { %>
                        (Your Answer)
                    <% } %>
                    <% if ("C".equals(correct)) { %>
                        (Correct Answer)
                    <% } %>
                </div>

                <div class="option
                    <%= "D".equals(correct) ? "correct" : "" %>
                    <%= "D".equals(selected) && !isCorrect ? "wrong" : "" %>">
                    D. <%= a[5] %>
                    <% if ("D".equals(selected)) { %>
                        (Your Answer)
                    <% } %>
                    <% if ("D".equals(correct)) { %>
                        (Correct Answer)
                    <% } %>
                </div>

                <% if (selected == null || selected.trim().isEmpty()) { %>

                    <h4 style="color:orange;">
                        Not Attempted
                    </h4>

                <% } else if (isCorrect) { %>

                    <h4 style="color:green;">
                        Correct Answer!
                    </h4>

                <% } else { %>

                    <h4 style="color:red;">
                        Wrong Answer!
                    </h4>

                <% } %>

            </div>

        <% } %>

    <% } else { %>

        <h3 style="text-align:center;">
            No Answer Details Found!
        </h3>

    <% } %>

    <a href="myResults" class="back-btn">
        Back to Results
    </a>

</body>
</html>
