<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/common/header.jsp" />

<h2 class="mb-4 text-info">Manage Donations</h2>

<div class="table-responsive">
<table class="table table-bordered align-middle">
  <thead class="table-dark">
    <tr>
      <th>ID</th>
      <th>Medicine</th>
      <th>Type</th>
      <th>Quantity</th>
      <th>Expiry</th>
      <th>Donor</th>
      <th>Status</th>
      <th>Actions</th>
    </tr>
  </thead>
  <tbody>
    <c:forEach var="donation" items="${donations}">
      <tr>
        <td>${donation.id}</td>
        <td>${donation.name}</td>
        <td>${donation.type}</td>
        <td>${donation.quantity}</td>
        <td>${donation.expiryDate}</td>
        <td>${donation.donorName}</td>
        <td>${donation.status}</td>
        <td>
          <form action="AdminDonationsServlet" method="post" style="display:inline;">
            <input type="hidden" name="donationId" value="${donation.id}" />
            <input type="hidden" name="status" value="Approved" />
            <button type="submit" class="btn btn-sm btn-success me-1" 
                    <c:if test="${donation.status == 'Approved'}">disabled</c:if>>
              Approve
            </button>
          </form>
          <form action="AdminDonationsServlet" method="post" style="display:inline;">
            <input type="hidden" name="donationId" value="${donation.id}" />
            <input type="hidden" name="status" value="Rejected" />
            <button type="submit" class="btn btn-sm btn-danger" 
                    <c:if test="${donation.status == 'Rejected'}">disabled</c:if>>
              Reject
            </button>
          </form>
        </td>
      </tr>
    </c:forEach>
  </tbody>
</table>
</div>

<jsp:include page="/common/footer.jsp" />
