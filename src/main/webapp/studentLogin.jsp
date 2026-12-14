
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Student Login</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">

    <style>
        body {
            background: #f1f5f9;
        }

        .login-box {
            width: 380px;
            margin: 100px auto;
            padding: 30px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 15px #ccc;
        }
    </style>
</head>

<body>

<div class="login-box">

    <h2 class="text-center mb-4">Student Login</h2>

    <% if(request.getParameter("success") != null) { %>
        <div class="alert alert-success">
            Registration Successful! Please Login.
        </div>
    <% } %>

    <% if(request.getParameter("error") != null) { %>
        <div class="alert alert-danger">
            Invalid Email or Password!
        </div>
    <% } %>

    <form action="studentLogin" method="post">

        <label>Email</label>
        <input type="email" name="email"
        class="form-control mb-3" required>

        <label>Password</label>
        <input type="password" name="password"
        class="form-control mb-3" required>

        <button type="submit" class="btn btn-primary w-100">
            Login
        </button>

        <a href="register.jsp"
        class="btn btn-secondary w-100 mt-2">
            New Student? Register
        </a>

        <a href="index.jsp"
        class="btn btn-light w-100 mt-2">
            Back to Home
        </a>

    </form>

</div>

</body>
</html>
