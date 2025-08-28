<%@page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/common/header.jsp" />

<h2>Admin Access Requests</h2>
<table class="table table-bordered">
    <thead>
        <tr>
            <th>Request ID</th>
            <th>User ID</th>
            <th>Request Date</th>
            <th>Status</th>
            <th>Actions</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="req" items="${requests}">
            <tr>
                <td>${req.id}</td>
                <td>${req.userId}</td>
                <td>${req.requestDate}</td>
                <td>${req.status}</td>
                <td>
                    <c:if test="${req.status == 'Pending'}">
                        <form action="AdminRequestActionServlet" method="post" style="display:inline;">
                            <input type="hidden" name="requestId" value="${req.id}" />
                            <button type="submit" name="action" value="approve" class="btn btn-success btn-sm">Approve</button>
                        </form>
                        <form action="AdminRequestActionServlet" method="post" style="display:inline;">
                            <input type="hidden" name="requestId" value="${req.id}" />
                            <button type="submit" name="action" value="reject" class="btn btn-danger btn-sm">Reject</button>
                        </form>
                    </c:if>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>

<jsp:include page="/common/footer.jsp" />
