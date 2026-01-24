<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="/common/header.jsp" />

<h2 class="mb-4">Donor Dashboard</h2>

<div class="row">
  <div class="col-md-6">
    <div class="card shadow-sm">
      <div class="card-body">
        <h5 class="card-title">Donate Medicine</h5>
        <p class="card-text">Provide details about medicines you want to donate.</p>
        <a href="#" class="btn btn-primary">Donate</a>
      </div>
    </div>
  </div>

  <div class="col-md-6">
    <div class="card shadow-sm">
      <div class="card-body">
        <h5 class="card-title">My Donations</h5>
        <p class="card-text">Track the medicines you have already donated.</p>
        <a href="#" class="btn btn-success">View</a>
      </div>
    </div>
  </div>
</div>

<jsp:include page="/common/footer.jsp" />
