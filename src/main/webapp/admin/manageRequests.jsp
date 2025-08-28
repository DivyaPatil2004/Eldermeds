<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Requests - ElderMeds</title>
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
    <h3 class="mb-4">Pending Requests</h3>
    <!-- Later we will fetch requests list from DB -->
    <table class="table table-bordered">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Medicine ID</th>
                <th>Requested Qty</th>
                <th>Caretaker</th>
                <th>Date</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <!-- Sample Row -->
            <tr>
                <td>1</td>
                <td>3</td>
                <td>10</td>
                <td>caretaker@example.com</td>
                <td>2025-08-23</td>
                <td>
                    <a href="../AdminServlet?action=approveRequest&id=1" class="btn btn-success btn-sm">Approve</a>
                    <a href="../AdminServlet?action=rejectRequest&id=1" class="btn btn-danger btn-sm">Reject</a>
                </td>
            </tr>
        </tbody>
    </table>
</div>

</body>
</html>
