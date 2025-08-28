<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Register - ElderMeds</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: #eef6f7;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        .card {
            border-radius: 20px;
            box-shadow: 0 8px 28px rgba(0,0,0,0.1);
            max-width: 450px;
            width: 100%;
        }
        h3 {
            color: #198754; /* Bootstrap success color */
            font-weight: 700;
            margin-bottom: 30px;
            text-align: center;
            letter-spacing: 1px;
        }
        label {
            font-weight: 600;
        }
        .form-control {
            border-radius: 12px;
            padding: 12px 16px;
            font-size: 1rem;
        }
        .btn-success {
            border-radius: 12px;
            font-weight: 700;
            padding: 12px;
        }
        .btn-success:hover {
            background-color: #146c43;
        }
        p.text-center a {
            color: #198754;
            font-weight: 600;
            text-decoration: none;
        }
        p.text-center a:hover {
            text-decoration: underline;
        }
        /* Validation styling */
        .was-validated .form-control:invalid {
            border-color: #dc3545;
        }
        .was-validated .form-control:valid {
            border-color: #198754;
        }
    </style>
</head>
<body>

<div class="card p-4">
    <h3>Register</h3>
    <form action="RegisterServlet" method="post" class="needs-validation" novalidate>
        <div class="mb-3">
            <label for="nameInput">Full Name</label>
            <input type="text" id="nameInput" name="name" class="form-control" required>
            <div class="invalid-feedback">Please enter your full name.</div>
        </div>
        <div class="mb-3">
            <label for="emailInput">Email</label>
            <input type="email" id="emailInput" name="email" class="form-control" required>
            <div class="invalid-feedback">Please enter a valid email address.</div>
        </div>
        <div class="mb-3">
            <label for="passwordInput">Password</label>
            <input type="password" id="passwordInput" name="password" class="form-control" required>
            <div class="invalid-feedback">Please enter a password.</div>
        </div>
        <div class="mb-3">
            <label for="roleSelect">Role</label>
            <select id="roleSelect" name="role" class="form-control" required>
                <option value="">-- Select Role --</option>
                <option value="donor">Donor</option>
                <option value="caretaker">Caretaker</option>
                
            </select>
            <div class="invalid-feedback">Please select a role.</div>
        </div>
        <button type="submit" class="btn btn-success w-100">Register</button>
    </form>
    <p class="text-center mt-3">Already have an account? <a href="login.jsp">Login</a></p>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Enable Bootstrap form validation feedback
    (() => {
        'use strict';
        const forms = document.querySelectorAll('.needs-validation');
        Array.from(forms).forEach(form => {
            form.addEventListener('submit', e => {
                if (!form.checkValidity()) {
                    e.preventDefault();
                    e.stopPropagation();
                }
                form.classList.add('was-validated');
            }, false);
        });
    })();
</script>

</body>
</html>
