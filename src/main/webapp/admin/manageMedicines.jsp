<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/common/header.jsp" />

<div class="container mt-4">
  <h2 class="mb-4">Manage Medicines</h2>

  <!-- Search and Filter -->
  <form class="row g-3 mb-4" method="get" action="<%=request.getContextPath()%>/AdminMedicinesServlet">
    <div class="col-md-4">
      <input type="text" class="form-control" name="searchName" placeholder="Search by Name" value="${param.searchName != null? param.searchName : ''}">
    </div>
    <div class="col-md-4">
      <input type="text" class="form-control" name="searchType" placeholder="Search by Type" value="${param.searchType != null? param.searchType : ''}">
    </div>
    <div class="col-md-4">
      <button type="submit" class="btn btn-primary">Search</button>
      <a href="<%=request.getContextPath()%>/AdminMedicinesServlet" class="btn btn-secondary ms-2">Reset</a>
    </div>
  </form>

  <!-- Add New Medicine Form -->
  <div class="card mb-4 shadow-sm">
    <div class="card-body">
      <h5 class="card-title">Add New Medicine</h5>
      <form action="<%=request.getContextPath()%>/AdminMedicinesServlet" method="post" class="row g-3">
        <input type="hidden" name="action" value="add" />
        <div class="col-md-4">
          <label for="name" class="form-label">Medicine Name*</label>
          <input type="text" class="form-control" id="name" name="name" required />
        </div>
        <div class="col-md-4">
          <label for="type" class="form-label">Type*</label>
          <input type="text" class="form-control" id="type" name="type" required />
        </div>
        <div class="col-md-4">
          <label for="description" class="form-label">Description</label>
          <input type="text" class="form-control" id="description" name="description" />
        </div>
        <div class="col-12">
          <button type="submit" class="btn btn-success">Add Medicine</button>
        </div>
      </form>
    </div>
  </div>

  <!-- Medicines Table -->
  <div class="card shadow-sm mb-5">
    <div class="card-body">
      <h5 class="card-title">Medicines List</h5>

      <table class="table table-striped table-hover table-responsive">
        <thead class="table-light">
          <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Type</th>
            <th>Description</th>
            <th>Actions</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach var="med" items="${medicines}">
            <tr>
              <td>${med.id}</td>
              <td>${med.name}</td>
              <td>${med.type}</td>
              <td>${med.description}</td>
              <td>
                <button type="button" class="btn btn-sm btn-primary me-1" data-bs-toggle="modal" data-bs-target="#editModal${med.id}" aria-controls="editModal${med.id}" aria-haspopup="true" aria-expanded="false" aria-label="Edit ${med.name}">Edit</button>
                <form action="<%=request.getContextPath()%>/AdminMedicinesServlet" method="post" style="display:inline-block;">
                  <input type="hidden" name="action" value="delete" />
                  <input type="hidden" name="id" value="${med.id}" />
                  <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('Delete medicine ${med.name}?');">Delete</button>
                </form>
              </td>
            </tr>

            <!-- Edit Modal -->
            <div class="modal fade" id="editModal${med.id}" tabindex="-1" aria-labelledby="editModalLabel${med.id}" aria-hidden="true">
              <div class="modal-dialog">
                <div class="modal-content">
                  <form action="<%=request.getContextPath()%>/AdminMedicinesServlet" method="post" class="p-3">
                    <div class="modal-header">
                      <h5 class="modal-title" id="editModalLabel${med.id}">Edit Medicine</h5>
                      <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                      <input type="hidden" name="action" value="edit" />
                      <input type="hidden" name="id" value="${med.id}" />
                      <div class="mb-3">
                        <label for="name${med.id}" class="form-label">Medicine Name*</label>
                        <input type="text" id="name${med.id}" name="name" class="form-control" value="${med.name}" required />
                      </div>
                      <div class="mb-3">
                        <label for="type${med.id}" class="form-label">Type*</label>
                        <input type="text" id="type${med.id}" name="type" class="form-control" value="${med.type}" required />
                      </div>
                      <div class="mb-3">
                        <label for="description${med.id}" class="form-label">Description</label>
                        <textarea id="description${med.id}" name="description" rows="3" class="form-control">${med.description}</textarea>
                      </div>
                    </div>
                    <div class="modal-footer">
                      <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                      <button type="submit" class="btn btn-primary">Save Changes</button>
                    </div>
                  </form>
                </div>
              </div>
            </div>

          </c:forEach>
        </tbody>
      </table>
    </div>
  </div>
</div>

<!-- Bootstrap JS bundle for modal functionality (if not included in common footer) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<jsp:include page="/common/footer.jsp" />
