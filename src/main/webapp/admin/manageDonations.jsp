<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Donations - ElderMeds</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="../index.jsp">ElderMeds Admin</a>
        <div>
            <a href="../logout.jsp" class="btn btn-danger">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <h3 class="mb-4">Pending Donations</h3>
    <!-- Later we will fetch donations list from DB -->
    <table class="table table-bordered">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Medicine</th>
                <th>Type</th>
                <th>Quantity</th>
                <th>Expiry</th>
                <th>Donor</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <!-- Sample Row (replace with DB data later) -->
            <tr>
                <td>1</td>
                <td>Paracetamol</td>
                <td>Tablet</td>
                <td>20</td>
                <td>2025-12-01</td>
                <td>donor@example.com</td>
                <td>
                    <a href="../AdminServlet?action=approveDonation&id=1" class="btn btn-success btn-sm">Approve</a>
                    <a href="../AdminServlet?action=rejectDonation&id=1" class="btn btn-danger btn-sm">Reject</a>
                </td>
            </tr>
        </tbody>
    </table>
</div>

</body>
</html>
