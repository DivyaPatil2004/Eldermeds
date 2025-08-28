<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>ElderMeds - Home</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        /* Custom styles */
        .hero-section {
            background: linear-gradient(135deg, #6f42c1, #6610f2);
            color: white;
            padding: 100px 20px;
            border-radius: 0 0 50px 50px;
        }
        .hero-section h1 {
            text-shadow: 2px 2px 8px rgba(0,0,0,0.4);
        }
        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 20px rgba(102, 16, 242, 0.4);
            transition: 0.3s ease;
        }
        .btn-custom {
            background-color: #6610f2;
            color: white;
            transition: background-color 0.3s ease;
        }
        .btn-custom:hover {
            background-color: #520dc2;
            color: #ffffff;
        }
        footer {
            background-color: #343a40;
            color: #bbb;
            padding: 20px 0;
            margin-top: 50px;
        }
    </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary sticky-top shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold fs-3" href="index.jsp">ElderMeds</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
            <a href="login.jsp" class="btn btn-outline-light me-3">Login</a>
            <a href="register.jsp" class="btn btn-warning">Register</a>
        </div>
    </div>
</nav>

<section class="hero-section text-center">
    <div class="container">
        <h1 class="display-3 fw-bold mb-3">Welcome to ElderMeds</h1>
        <p class="lead fs-4 mb-4">Donate unused medicines or request medicines for old age homes with ease and trust.</p>
        <a href="login.jsp" class="btn btn-custom btn-lg px-5 shadow">Get Started</a>
    </div>
</section>

<section class="container my-5">
    <div class="row g-4 justify-content-center text-center">
        <div class="col-md-4">
            <div class="card p-4 feature-card h-100 border-0 shadow-sm rounded">
                <div class="card-body">
                    <h5 class="card-title mb-3">Donate Medicines</h5>
                    <p class="card-text text-muted">Easily donate your unused medicines to help those in need.</p>
                    <a href="donateMedicine.jsp" class="btn btn-primary">Donate Now</a>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card p-4 feature-card h-100 border-0 shadow-sm rounded">
                <div class="card-body">
                    <h5 class="card-title mb-3">Request Medicines</h5>
                    <p class="card-text text-muted">Request medicines for old age homes quickly and securely.</p>
                    <a href="requestMedicine.jsp" class="btn btn-primary">Request Now</a>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card p-4 feature-card h-100 border-0 shadow-sm rounded">
                <div class="card-body">
                    <h5 class="card-title mb-3">Manage Donations</h5>
                    <p class="card-text text-muted">Track and manage your donation history efficiently.</p>
                    <a href="manageDonations.jsp" class="btn btn-primary">Manage</a>
                </div>
            </div>
        </div>
    </div>
</section>

<footer class="text-center">
    <div class="container">
        <p>&copy; 2025 ElderMeds. All rights reserved.</p>
    </div>
</footer>

<!-- Bootstrap JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
