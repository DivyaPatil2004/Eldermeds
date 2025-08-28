<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="/common/header.jsp" />


<h2 class="mb-4 fw-bold text-primary">Donor Dashboard</h2>

<div class="row g-4">
  <div class="col-md-6">
    <div class="card shadow-sm border-0 rounded-4 h-100">
      <div class="card-body d-flex flex-column">
        <h5 class="card-title text-primary mb-3"><i class="bi bi-gift-fill me-2"></i>Donate Medicine</h5>
        <p class="card-text flex-grow-1 text-secondary">Provide details about medicines you want to donate.</p>
        <a href="donateMedicine.jsp" class="btn btn-primary mt-auto shadow-sm">Donate</a>
      </div>
    </div>
  </div>

  <div class="col-md-6">
    <div class="card shadow-sm border-0 rounded-4 h-100">
      <div class="card-body d-flex flex-column">
        <h5 class="card-title text-success mb-3"><i class="bi bi-box-seam me-2"></i>My Donations</h5>
        <p class="card-text flex-grow-1 text-secondary">Track the medicines you have already donated.</p>
        <a href="<%=request.getContextPath()%>/MyDonationsServlet" class="btn btn-success mt-auto shadow-sm">View</a>
      </div>
    </div>
  </div>
</div>

<!-- Request Admin Access Button -->
<div class="mt-4">
  <form action="<%=request.getContextPath()%>/RequestAdminAccessServlet" method="post">
    <button type="submit" class="btn btn-warning">
      Request Admin Access
    </button>
  </form>
</div>

<jsp:include page="/common/footer.jsp" />
