
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Student Registration</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">

    <style>
        body {
            background: #f1f5f9;
        }

        .register-box {
            width: 420px;
            margin: 70px auto;
            padding: 30px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 15px #ccc;
        }
    </style>
</head>

<body>

<div class="register-box">

    <h2 class="text-center mb-4">Student Registration</h2>

    <% if(request.getParameter("error") != null) { %>
        <div class="alert alert-danger">
            Registration Failed! Email may already exist.
        </div>
    <% } %>

    <form action="studentRegister" method="post">

        <label>Full Name</label>
        <input type="text" name="name"
        class="form-control mb-3" required>

        <label>Email</label>
        <input type="email" name="email"
        class="form-control mb-3" required>

        <label>Password</label>
        <input type="password" name="password"
        class="form-control mb-3" required>

        <button type="submit" class="btn btn-primary w-100">
            Register
        </button>

        <a href="studentLogin.jsp"
        class="btn btn-secondary w-100 mt-2">
            Already Registered? Login
        </a>

    </form>

</div>

</body>
</html>
