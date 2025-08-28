<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Login - ElderMeds</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: #eef6f7 url('images/medicine-bg.png') repeat;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .login-card {
            background: #fff;
            border-radius: 20px;
            box-shadow: 0px 8px 30px rgba(0,0,0,0.12);
            padding: 40px 30px;
            max-width: 400px;
            width: 100%;
            text-align: center;
        }
        .login-card img {
            width: 90px;
            margin-bottom: 20px;
            filter: drop-shadow(0 0 5px #004d40a0);
        }
        .login-card h3 {
            color: #00796b;
            font-weight: 700;
            margin-bottom: 30px;
            letter-spacing: 1px;
        }
        .form-control {
            border-radius: 12px;
            padding: 14px 20px;
            font-size: 1rem;
        }
        .btn-custom {
            background-color: #00796b;
            color: white;
            border-radius: 12px;
            font-weight: 700;
            padding: 12px;
            transition: background-color 0.3s ease;
            box-shadow: 0 4px 15px #00796baa;
            width: 100%;
        }
        .btn-custom:hover {
            background-color: #004d40;
            box-shadow: 0 6px 20px #004d40cc;
        }
        .extra-links {
            font-size: 14px;
            margin-top: 15px;
            display: flex;
            justify-content: space-between;
        }
        .extra-links a {
            color: #00796b;
            font-weight: 500;
            text-decoration: none;
            transition: color 0.2s ease;
        }
        .extra-links a:hover {
            color: #004d40;
            text-decoration: underline;
        }
        .form-check-label {
            user-select: none;
        }
        /* Validation error styling */
        .was-validated .form-control:invalid {
            border-color: #dc3545;
        }
        .was-validated .form-control:valid {
            border-color: #28a745;
        }
    </style>
</head>
<body>

<div class="login-card">
    <img src="images/logo.png" alt="Medicine Donation Logo" />
    <h3>Medicine Donation</h3>

    <form action="LoginServlet" method="post" class="needs-validation" novalidate>
        <div class="mb-3">
            <input type="text" name="email" class="form-control" placeholder="email" required>
            <div class="invalid-feedback">
                Please enter your email.
            </div>
        </div>
        <div class="mb-3">
            <input type="password" name="password" class="form-control" placeholder="Password" required>
            <div class="invalid-feedback">
                Please enter your password.
            </div>
        </div>
        <div class="d-flex justify-content-between align-items-center mb-3">
            <div class="form-check">
                <input type="checkbox" id="remember" class="form-check-input">
                <label for="remember" class="form-check-label">Remember me</label>
            </div>
            <a href="#" class="text-decoration-none">Forgot password?</a>
        </div>
        <button type="submit" class="btn btn-custom">LOG IN</button>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Bootstrap form validation
    (() => {
        'use strict'
        const forms = document.querySelectorAll('.needs-validation')
        Array.from(forms).forEach(form => {
            form.addEventListener('submit', event => {
                if (!form.checkValidity()) {
                    event.preventDefault()
                    event.stopPropagation()
                }
                form.classList.add('was-validated')
            }, false)
        })
    })()
</script>

</body>
</html>
