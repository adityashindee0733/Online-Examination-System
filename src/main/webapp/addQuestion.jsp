<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Question</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">

    <style>
        body {
            background: #f1f5f9;
        }

        .question-box {
            width: 550px;
            margin: 50px auto;
            padding: 30px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 15px #ccc;
        }
    </style>
</head>

<body>

<div class="question-box">

    <h2 class="text-center mb-4">Add New Question</h2>

    <% if(request.getParameter("success") != null) { %>
        <div class="alert alert-success">
            Question Added Successfully!
        </div>
    <% } %>

    <% if(request.getParameter("error") != null) { %>
        <div class="alert alert-danger">
            Failed to Add Question!
        </div>
    <% } %>

    <form action="addQuestion" method="post">

        <label>Question</label>
        <textarea name="question" class="form-control mb-3"
        required></textarea>

        <label>Option A</label>
        <input type="text" name="optionA"
        class="form-control mb-3" required>

        <label>Option B</label>
        <input type="text" name="optionB"
        class="form-control mb-3" required>

        <label>Option C</label>
        <input type="text" name="optionC"
        class="form-control mb-3" required>

        <label>Option D</label>
        <input type="text" name="optionD"
        class="form-control mb-3" required>

        <label>Correct Option</label>
        <select name="correctOption" class="form-select mb-3" required>
            <option value="">Select Correct Option</option>
            <option value="A">Option A</option>
            <option value="B">Option B</option>
            <option value="C">Option C</option>
            <option value="D">Option D</option>
        </select>

        <button type="submit" class="btn btn-primary w-100">
            Add Question
        </button>

        <a href="adminDashboard.jsp"
        class="btn btn-secondary w-100 mt-2">
            Back to Dashboard
        </a>

    </form>

</div>

</body>
</html>
