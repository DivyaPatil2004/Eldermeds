<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.user.User" %>
<jsp:include page="/common/header.jsp" />

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("../login.jsp?msg=Please login first");
        return;
    }
    String role = (String) session.getAttribute("role");
%>

<div class="d-flex justify-content-center align-items-center" style="min-height: 60vh;">
    <div class="card shadow-lg border-0 rounded-4" style="max-width: 500px; width: 100%;">
        <div class="card-header bg-primary text-white text-center rounded-top-4">
            <h4 class="mb-0"><i class="bi bi-person-circle me-2"></i>My Profile</h4>
        </div>
        <div class="card-body p-4">
            <div class="d-flex align-items-center mb-4">
                <i class="bi bi-person-fill fs-3 text-primary me-3"></i>
                <div>
                    <label class="form-label fw-semibold mb-0">Name</label>
                    <p class="fs-5 mb-0"><%= user.getUsername() %></p>
                </div>
            </div>
            <div class="d-flex align-items-center mb-4">
                <i class="bi bi-envelope-fill fs-3 text-success me-3"></i>
                <div>
                    <label class="form-label fw-semibold mb-0">Email</label>
                    <p class="fs-5 mb-0"><%= user.getEmail() %></p>
                </div>
            </div>
            <div class="d-flex align-items-center mb-4">
                <i class="bi bi-shield-lock-fill fs-3 text-warning me-3"></i>
                <div>
                    <label class="form-label fw-semibold mb-0">Role</label>
                    <p class="fs-5 mb-0 text-capitalize"><%= user.getRole() %></p>
                </div>
            </div>
        </div>
        <div class="card-footer d-flex justify-content-center gap-3">
            <%
                if ("Donor".equalsIgnoreCase(role)) {
            %>
                <a href="<%=request.getContextPath()%>/donor/donor-dashboard.jsp" class="btn btn-outline-primary"><i class="bi bi-arrow-left-circle me-1"></i>Back to Dashboard</a>
            <%
                } else if ("Admin".equalsIgnoreCase(role)) {
            %>
                <a href="<%=request.getContextPath()%>/admin/admin-dashboard.jsp" class="btn btn-outline-primary"><i class="bi bi-arrow-left-circle me-1"></i>Back to Dashboard</a>
            <%
                } else if ("Caretaker".equalsIgnoreCase(role)) {
            %>
                <a href="<%=request.getContextPath()%>/caretaker/caretaker-dashboard.jsp" class="btn btn-outline-primary"><i class="bi bi-arrow-left-circle me-1"></i>Back to Dashboard</a>
            <%
                }
            %>
            <a href="../LogoutServlet" class="btn btn-danger"><i class="bi bi-box-arrow-right me-1"></i>Logout</a>
        </div>
    </div>
</div>

<!-- Bootstrap Icons CDN (if not included in header.jsp) -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet" />

<jsp:include page="/common/footer.jsp" />
