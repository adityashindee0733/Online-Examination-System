
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>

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

    <h2 class="text-center mb-4">Admin Login</h2>

    <% if(request.getParameter("error") != null) { %>
        <div class="alert alert-danger">
            Invalid Username or Password!
        </div>
    <% } %>

    <form action="adminLogin" method="post">

        <div class="mb-3">
            <label>Username</label>
            <input type="text" name="username"
            class="form-control" required>
        </div>

        <div class="mb-3">
            <label>Password</label>
            <input type="password" name="password"
            class="form-control" required>
        </div>

        <button type="submit" class="btn btn-primary w-100">
            Login
        </button>

        <a href="index.jsp"
        class="btn btn-secondary w-100 mt-2">
            Back to Home
        </a>

    </form>

</div>

</body>
</html>
