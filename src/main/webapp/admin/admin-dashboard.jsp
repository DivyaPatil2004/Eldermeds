<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="/common/header.jsp" />

<div class="d-flex flex-column justify-content-center" style="min-height:65vh;">
  <h2 class="mb-5 fw-bold text-primary">Admin Dashboard - Manage Your App</h2>

  <div class="row g-4">
    <!-- User Management -->
    <div class="col-md-3">
      <div class="card shadow-sm border-0 rounded-4 h-100">
        <div class="card-body d-flex flex-column justify-content-between">
          <div>
            <h5 class="card-title text-primary mb-3">
              <i class="bi bi-people-fill me-2"></i>Manage Users
            </h5>
            <p class="card-text text-secondary mb-4">View, edit, approve admin requests, or remove users.</p>
          </div>
          <div>
            <a href="<%=request.getContextPath()%>/ManageUsersServlet" class="btn btn-primary w-100 mb-2 btn-hover">
              <i class="bi bi-pencil-square me-1"></i>Manage Users
            </a>
            <a href="../AdminRequestsServlet" class="btn btn-outline-primary w-100 btn-hover">
              <i class="bi bi-person-badge me-1"></i>Admin Requests
            </a>
          </div>
        </div>
      </div>
    </div>

    <!-- Medicine Management -->
    <div class="col-md-3">
      <div class="card shadow-sm border-0 rounded-4 h-100">
        <div class="card-body d-flex flex-column justify-content-between">
          <div>
            <h5 class="card-title text-success mb-3">
              <i class="bi bi-capsule-pill me-2"></i>Manage Medicines
            </h5>
            <p class="card-text text-secondary mb-4">Add/update medicines and review donations.</p>
          </div>
          <div>
            <a href="manageMedicines.jsp" class="btn btn-success w-100 btn-hover">
              <i class="bi bi-plus-circle me-1"></i>Manage Medicines
            </a>
          </div>
        </div>
      </div>
    </div>

    <!-- Donations Management -->
    <div class="col-md-3">
      <div class="card shadow-sm border-0 rounded-4 h-100">
        <div class="card-body d-flex flex-column justify-content-between">
          <div>
            <h5 class="card-title text-info mb-3">
              <i class="bi bi-box-seam me-2"></i>Manage Donations
            </h5>
            <p class="card-text text-secondary mb-4">Approve/reject donations and track delivery.</p>
          </div>
          <div>
            <a href="../AdminDonationsServlet" class="btn btn-info w-100 btn-hover">
              <i class="bi bi-check-circle me-1"></i>Manage Donations
            </a>
          </div>
        </div>
      </div>
    </div>

    <!-- Reports & Analytics -->
    <div class="col-md-3">
      <div class="card shadow-sm border-0 rounded-4 h-100">
        <div class="card-body d-flex flex-column justify-content-between">
          <div>
            <h5 class="card-title text-warning mb-3">
              <i class="bi bi-bar-chart-line-fill me-2"></i>Reports & Analytics
            </h5>
            <p class="card-text text-secondary mb-4">Donation trends, user stats, and more.</p>
          </div>
          <div>
            <a href="../AdminReportsServlet" class="btn btn-warning w-100 btn-hover">
              <i class="bi bi-graph-up me-1"></i>View Reports
            </a>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<style>
  .btn-hover {
    transition: box-shadow 0.3s ease, transform 0.2s ease;
  }
  .btn-hover:hover {
    box-shadow: 0 8px 24px rgba(0, 123, 255, 0.25);
    transform: translateY(-3px) scale(1.05);
  }
  .card-title i {
    vertical-align: middle;
  }
</style>

<jsp:include page="/common/footer.jsp" />
