<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Request Medicine - ElderMeds</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-info">
    <div class="container">
        <a class="navbar-brand" href="../index.jsp">ElderMeds</a>
        <div>
            <a href="../logout.jsp" class="btn btn-danger">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-lg p-4">
                <h3 class="text-center text-info">Request Medicine</h3>
                <form action="../RequestServlet" method="post">
                    <input type="hidden" name="action" value="request">
                    
                    <div class="mb-3">
                        <label>Medicine ID</label>
                        <input type="number" name="medicine_id" class="form-control" placeholder="Enter Medicine ID" required>
                    </div>

                    <div class="mb-3">
                        <label>Quantity</label>
                        <input type="number" name="quantity" class="form-control" required>
                    </div>

                    <button type="submit" class="btn btn-info w-100">Request</button>
                </form>
            </div>
        </div>
    </div>
</div>

</body>
</html>
