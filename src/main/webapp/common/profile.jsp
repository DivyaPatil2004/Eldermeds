<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.user.User" %>
<jsp:include page="/common/header.jsp" />   

<%
    // Session check
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("../login.jsp?msg=Please login first");
        return;
    }

    String name = (String) session.getAttribute("username");
    String email = (String) session.getAttribute("email");
    String role = (String) session.getAttribute("role");  // Donor/Admin/Caretaker
%>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-8 col-lg-6">
            <div class="card shadow-lg border-0 rounded-4">
                <div class="card-header bg-primary text-white text-center rounded-top-4">
                    <h4 class="mb-0">My Profile</h4>
                </div>
                <div class="card-body p-4">
                    <div class="mb-3">
                        <label class="form-label fw-bold">Name:</label>
                        <p class="form-control-plaintext"><%= user.getUsername() %></p>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold">Email:</label>
                        <p class="form-control-plaintext"><%= user.getEmail() %></p>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold">Role:</label>
                        <p class="form-control-plaintext"><%= user.getRole() %></p>
                    </div>
                </div>
                <div class="card-footer text-center">
                    <%
                        if ("Donor".equalsIgnoreCase(role)) {
                    %>
                        <a href="donor/donar-dashboard.jsp" class="btn btn-outline-primary btn-sm me-2">Back to Dashboard</a>
                    <%
                        } else if ("Admin".equalsIgnoreCase(role)) {
                    %>
                        <a href="admin/admin-dashboard.jsp" class="btn btn-outline-primary btn-sm me-2">Back to Dashboard</a>
                    <%
                        } else if ("Caretaker".equalsIgnoreCase(role)) {
                    %>
                        <a href="caretaker/caretaker-dashboard.jsp" class="btn btn-outline-primary btn-sm me-2">Back to Dashboard</a>
                    <%
                        }
                    %>
                    <a href="../LogoutServlet" class="btn btn-danger btn-sm">Logout</a>
                </div>
            </div>
        </div>
    </div>
</div>



<jsp:include page="/common/footer.jsp" />