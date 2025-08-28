<%@page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/common/header.jsp" />

<h2>Manage Users</h2>
<table class="table table-bordered">
    <thead>
        <tr><th>ID</th><th>Name</th><th>Email</th><th>Role</th><th>Actions</th></tr>
    </thead>
    <tbody>
        <c:forEach var="user" items="${users}">
            <tr>
                <td>${user.id}</td>
                <td>${user.username}</td>
                <td>${user.email}</td>
                <td>${user.role}</td>
                <td>
                    <form action="ManageUsersServlet" method="post" style="display:inline;">
                        <input type="hidden" name="userId" value="${user.id}" />
                        <select name="role">
                            
                            <option value="donor" ${user.role == 'donor' ? 'selected' : ''}>Donor</option>
                            <option value="caretaker" ${user.role == 'caretaker' ? 'selected' : ''}>Caretaker</option>
                        </select>
                        <button type="submit" name="action" value="updateRole" class="btn btn-primary btn-sm">Update</button>
                    </form>
                    <form action="ManageUsersServlet" method="post" style="display:inline;">
                        <input type="hidden" name="userId" value="${user.id}" />
                        <button type="submit" name="action" value="delete" class="btn btn-danger btn-sm" onclick="return confirm('Delete user?');">Delete</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>

<jsp:include page="/common/footer.jsp" />
