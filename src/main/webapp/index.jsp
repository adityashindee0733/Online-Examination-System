
<!DOCTYPE html>
<html>
<head>
    <title>Online Examination System</title>

    <link rel="stylesheet"
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

    <style>
        body {
            background: #f1f5f9;
            font-family: Arial, sans-serif;
        }

        .main {
            margin-top: 100px;
            text-align: center;
        }

        .card {
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 4px 12px #ccc;
            transition: 0.3s;
            height: 310px;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px #bbb;
        }

        .card p {
            min-height: 45px;
        }

        .btn {
            width: 240px;
            margin: 8px;
        }
    </style>
</head>

<body>

    <nav class="navbar navbar-dark bg-primary">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">
                Online Examination System
            </a>
        </div>
    </nav>

    <div class="container main">

        <h1 class="fw-bold">Welcome to Online Examination System</h1>

        <p class="text-muted">
            Test Your Knowledge Anytime, Anywhere
        </p>

        <div class="row justify-content-center mt-5">

            <!-- Admin Box -->
            <div class="col-md-4 mb-4">
                <div class="card">

                    <h3>Admin</h3>

                    <p>
                        Manage questions and view student results.
                    </p>

                    <a href="adminLogin.jsp"
                    class="btn btn-primary">
                        Admin Login
                    </a>

                </div>
            </div>

            <!-- Student Box -->
            <div class="col-md-4 mb-4">
                <div class="card">

                    <h3>Student</h3>

                    <p>
                        Login or register to attend examinations.
                    </p>

                    <a href="studentLogin.jsp"
                    class="btn btn-success">
                        Student Login
                    </a>

                    <a href="register.jsp"
                    class="btn btn-outline-success">
                        Register
                    </a>

                </div>
            </div>

        </div>
    </div>

</body>
</html>
