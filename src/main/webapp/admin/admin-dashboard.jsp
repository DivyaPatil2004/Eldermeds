<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="/common/header.jsp" />


<h2 class="mb-4">Admin Dashboard</h2>

<div class="row">
  <div class="col-md-4">
    <div class="card shadow-sm">
      <div class="card-body">
        <h5 class="card-title">Manage Users</h5>
        <p class="card-text">View, edit, or remove users from the system.</p>
        <a href="#" class="btn btn-primary">Go</a>
      </div>
    </div>
  </div>

  <div class="col-md-4">
    <div class="card shadow-sm">
      <div class="card-body">
        <h5 class="card-title">Manage Medicines</h5>
        <p class="card-text">Add or update medicines in the system.</p>
        <a href="#" class="btn btn-success">Go</a>
      </div>
    </div>
  </div>

  <div class="col-md-4">
    <div class="card shadow-sm">
      <div class="card-body">
        <h5 class="card-title">Reports</h5>
        <p class="card-text">View donation and caretaker activity reports.</p>
        <a href="#" class="btn btn-warning">Go</a>
      </div>
    </div>
  </div>
</div>

<jsp:include page="/common/footer.jsp" />
