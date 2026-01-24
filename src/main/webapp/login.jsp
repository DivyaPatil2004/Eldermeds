<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Login - ElderMeds</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: #f0f8f8 url('images/medicine-bg.png') repeat; /* optional background pattern */
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .login-card {
            background: #fff;
            border-radius: 20px;
            box-shadow: 0px 6px 20px rgba(0,0,0,0.1);
            padding: 40px;
            width: 380px;
        }
        .login-card img {
            width: 80px;
            display: block;
            margin: 0 auto 15px;
        }
        .login-card h3 {
            text-align: center;
            font-weight: bold;
            margin-bottom: 25px;
            color: #00796b;
        }
        .form-control {
            border-radius: 10px;
            padding: 12px;
        }
        .btn-custom {
            background: #00796b;
            color: white;
            border-radius: 10px;
            padding: 12px;
            font-weight: bold;
            transition: 0.3s;
        }
        .btn-custom:hover {
            background: #004d40;
        }
        .extra-links {
            display: flex;
            justify-content: space-between;
            font-size: 14px;
            margin-top: 10px;
        }
    </style>
</head>
<body>

<div class="login-card">
    <!-- Logo (use your medicine donation logo or sample icon) -->
    <img src="./images/logo.png" alt="Medicine Donation Logo">
    <h3>Medicine Donation</h3>

    <form action="LoginServlet" method="post">
        <div class="mb-3">
            <input type="text" name="email" class="form-control" placeholder="Username" required>
        </div>
        <div class="mb-3">
            <input type="password" name="password" class="form-control" placeholder="Password" required>
        </div>
        <div class="d-flex justify-content-between align-items-center mb-3">
            <div>
                <input type="checkbox" id="remember"> <label for="remember">Remember me</label>
            </div>
            <a href="#" class="text-decoration-none">Forgot password?</a>
        </div>
        <button type="submit" class="btn btn-custom w-100">LOG IN</button>
    </form>
</div>

</body>
</html>
