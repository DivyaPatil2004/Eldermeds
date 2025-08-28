<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/common/header.jsp" />

<h2 class="mb-4 text-success">My Donations</h2>

<div class="table-responsive">
  <table class="table table-striped align-middle">
    <thead class="table-dark">
      <tr>
        <th scope="col">ID</th>
        <th scope="col">Medicine</th>
        <th scope="col">Type</th>
        <th scope="col">Quantity</th>
        <th scope="col">Expiry</th>
        <th scope="col">Status</th>
        <th scope="col">Date</th>
      </tr>
    </thead>
    <tbody>
      <c:forEach var="donation" items="${requestScope.myDonations}">
        <tr>
          <td>${donation.id}</td>
          <td>${donation.name}</td>
          <td>${donation.type}</td>
          <td>${donation.quantity}</td>
          <td>${donation.expiryDate}</td>             <!-- Corrected -->
          <td>
            <c:choose>
                <c:when test="${donation.status == 'Pending'}">
                  <span class="badge bg-warning text-dark">Pending</span>
                </c:when>
                <c:when test="${donation.status == 'Approved'}">
                  <span class="badge bg-success">Approved</span>
                </c:when>
                <c:when test="${donation.status == 'Rejected'}">
                  <span class="badge bg-danger">Rejected</span>
                </c:when>
                <c:otherwise>
                  ${donation.status}
                </c:otherwise>
            </c:choose>
          </td>
          <td>${donation.createdAt}</td>               <!-- Corrected -->
        </tr>
      </c:forEach>
    </tbody>
  </table>
</div>

<jsp:include page="/common/footer.jsp" />
