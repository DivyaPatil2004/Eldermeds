<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="/common/header.jsp" />


<h2 class="mb-4">Caretaker Dashboard</h2>

<div class="row">
  <div class="col-md-6">
    <div class="card shadow-sm">
      <div class="card-body">
        <h5 class="card-title">Request Medicines</h5>
        <p class="card-text">Place requests for medicines needed by elders.</p>
        <a href="#" class="btn btn-primary">Request</a>
      </div>
    </div>
  </div>

  <div class="col-md-6">
    <div class="card shadow-sm">
      <div class="card-body">
        <h5 class="card-title">Assigned Donations</h5>
        <p class="card-text">View medicines assigned to you for distribution.</p>
        <a href="#" class="btn btn-success">View</a>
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
