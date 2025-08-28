<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Donate Medicine - ElderMeds</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #e9f7ef;
        }
        .card {
            border-radius: 1rem;
            box-shadow: 0 0.75rem 1.5rem rgba(40, 108, 90, 0.15);
        }
        h3 {
            font-weight: 700;
            margin-bottom: 1.5rem;
            color: #198754;
        }
        label {
            font-weight: 600;
        }
        .btn-success {
            border-radius: 50px;
            font-weight: 600;
            padding: 12px;
            transition: background-color 0.3s ease;
        }
        .btn-success:hover {
            background-color: #0b5e3b;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-success shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="../index.jsp">ElderMeds</a>
        <div>
            <a href="../logout.jsp" class="btn btn-danger rounded-pill fw-semibold px-4">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card p-4">
                <h3 class="text-center">Donate Medicine</h3>
                <form action="../DonateMedicineServlet" method="post" class="needs-validation" novalidate>
                    <input type="hidden" name="action" value="donate">

                    <div class="mb-4">
                        <label for="name" class="form-label">Medicine Name</label>
                        <input type="text" id="name" name="name" class="form-control" placeholder="Enter medicine name" required>
                        <div class="invalid-feedback">
                            Please provide the medicine name.
                        </div>
                    </div>

                    <div class="mb-4">
                        <label for="type" class="form-label">Type</label>
                        <select id="type" name="type" class="form-select" required>
                            <option value="" disabled selected>Select medicine type</option>
                            <option value="Tablet">Tablet</option>
                            <option value="Syrup">Syrup</option>
                            <option value="Injection">Injection</option>
                        </select>
                        <div class="invalid-feedback">
                            Please select a medicine type.
                        </div>
                    </div>

                    <div class="mb-4">
                        <label for="quantity" class="form-label">Quantity</label>
                        <input type="number" id="quantity" name="quantity" class="form-control" min="1" placeholder="Enter quantity" required>
                        <div class="invalid-feedback">
                            Please enter a valid quantity (minimum 1).
                        </div>
                    </div>

                    <div class="mb-4">
                        <label for="expiry_date" class="form-label">Expiry Date</label>
                        <input type="date" id="expiry_date" name="expiry_date" class="form-control" required>
                        <div class="invalid-feedback">
                            Please select the expiry date.
                        </div>
                    </div>

                    <button type="submit" class="btn btn-success w-100">Donate</button>
                </form>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Bootstrap form validation
    (() => {
        'use strict';
        const forms = document.querySelectorAll('.needs-validation');
        Array.from(forms).forEach(form => {
            form.addEventListener('submit', event => {
                if (!form.checkValidity()) {
                    event.preventDefault();
                    event.stopPropagation();
                }
                form.classList.add('was-validated');
            }, false);
        });
    })();
</script>

</body>
</html>
