<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/common/header.jsp" />

<!-- Chart.js CDN -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
  /* Chart container size */
  .chart-container {
    position: relative;
    width: 100%;
    max-width: 400px;
    height: 300px;
    margin: auto;
  }
</style>

<div class="container mt-4">
  <h2 class="mb-4 text-warning fw-bold">Donation Trends by Month</h2>
  <div class="row mb-4">
    <div class="col-lg-6 mb-4">
      <div class="card shadow-sm h-100">
        <div class="card-body">
          <h5 class="card-title mb-3">Monthly Donations Table</h5>
          <table class="table table-bordered table-sm">
              <thead>
                  <tr>
                      <th>Month</th>
                      <th>Total Donations</th>
                  </tr>
              </thead>
              <tbody>
                  <c:forEach var="row" items="${donationsByMonth}">
                      <tr>
                          <td>${row[0]}</td>
                          <td>${row[1]}</td>
                      </tr>
                  </c:forEach>
              </tbody>
          </table>
        </div>
      </div>
    </div>
    <div class="col-lg-6 mb-4 d-flex align-items-center justify-content-center">
      <div class="chart-container">
        <canvas id="donationsChart"></canvas>
      </div>
    </div>
  </div>
  
  <h2 class="mb-4 text-warning fw-bold">Reports & Analytics</h2>
  <div class="row g-4">
    <div class="col-md-6">
      <div class="card shadow-sm">
        <div class="card-body">
          <h5 class="card-title">User Stats by Role</h5>
          <table class="table table-bordered table-sm w-100 mb-3">
              <thead>
                  <tr>
                      <th>Role</th>
                      <th>Total Users</th>
                  </tr>
              </thead>
              <tbody>
                  <c:forEach var="row" items="${userRoleStats}">
                      <tr>
                          <td>${row[0]}</td>
                          <td>${row[1]}</td>
                      </tr>
                  </c:forEach>
              </tbody>
          </table>
          <div class="chart-container">
            <canvas id="userRoleChart"></canvas>
          </div>
        </div>
      </div>
    </div>
  
    <div class="col-md-6">
      <div class="card shadow-sm">
        <div class="card-body">
          <h5 class="card-title">Donation Status Distribution</h5>
          <table class="table table-bordered table-sm w-100 mb-3">
              <thead>
                  <tr>
                      <th>Status</th>
                      <th>Total Donations</th>
                  </tr>
              </thead>
              <tbody>
                  <c:forEach var="row" items="${donationStatusStats}">
                      <tr>
                          <td>${row[0]}</td>
                          <td>${row[1]}</td>
                      </tr>
                  </c:forEach>
              </tbody>
          </table>
          <div class="chart-container">
            <canvas id="donationStatusChart"></canvas>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<script>
  var donationLabels = [
      <c:forEach var="row" items="${donationsByMonth}" varStatus="loop">
          "${row[0]}"<c:if test="${!loop.last}">,</c:if>
      </c:forEach>
  ];
  var donationData = [
      <c:forEach var="row" items="${donationsByMonth}" varStatus="loop">
          ${row[1]}<c:if test="${!loop.last}">,</c:if>
      </c:forEach>
  ];

  var ctx = document.getElementById('donationsChart').getContext('2d');
  var donationsChart = new Chart(ctx, {
      type: 'bar',
      data: {
          labels: donationLabels,
          datasets: [{
              label: 'Donations by Month',
              data: donationData,
              backgroundColor: 'rgba(54,162,235,0.6)',
              borderColor: 'rgba(54,162,235,1)',
              borderWidth: 1
          }]
      },
      options: {
          responsive: true,
          maintainAspectRatio: false,
          scales: { y: { beginAtZero: true } }
      }
  });

  var userRoleLabels = [
      <c:forEach var="row" items="${userRoleStats}" varStatus="loop">
          "${row[0]}"<c:if test="${!loop.last}">,</c:if>
      </c:forEach>
  ];
  var userRoleData = [
      <c:forEach var="row" items="${userRoleStats}" varStatus="loop">
          ${row[1]}<c:if test="${!loop.last}">,</c:if>
      </c:forEach>
  ];
  var ctxRole = document.getElementById('userRoleChart').getContext('2d');
  var userRoleChart = new Chart(ctxRole, {
      type: 'pie',
      data: {
          labels: userRoleLabels,
          datasets: [{
              data: userRoleData,
              backgroundColor: [
                  'rgba(255,99,132,0.7)',
                  'rgba(255,206,86,0.7)',
                  'rgba(75,192,192,0.7)',
                  'rgba(153,102,255,0.7)'
              ],
              borderWidth: 1
          }]
      },
      options: {
          responsive: true,
          maintainAspectRatio: false,
          plugins: { legend: { position: 'bottom' } }
      }
  });

  var donationStatusLabels = [
      <c:forEach var="row" items="${donationStatusStats}" varStatus="loop">
          "${row[0]}"<c:if test="${!loop.last}">,</c:if>
      </c:forEach>
  ];
  var donationStatusData = [
      <c:forEach var="row" items="${donationStatusStats}" varStatus="loop">
          ${row[1]}<c:if test="${!loop.last}">,</c:if>
      </c:forEach>
  ];
  var ctxStatus = document.getElementById('donationStatusChart').getContext('2d');
  var donationStatusChart = new Chart(ctxStatus, {
      type: 'doughnut',
      data: {
          labels: donationStatusLabels,
          datasets: [{
              data: donationStatusData,
              backgroundColor: [
                  'rgba(54, 162, 235, 0.7)',
                  'rgba(255, 206, 86, 0.7)',
                  'rgba(255, 99, 132, 0.7)'
              ],
              borderWidth: 1
          }]
      },
      options: {
          responsive: true,
          maintainAspectRatio: false,
          plugins: { legend: { position: 'bottom' } }
      }
  });
</script>

<jsp:include page="/common/footer.jsp" />
