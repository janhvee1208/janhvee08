<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="container mt-5">
    <h2>Employee Management System</h2>
    <table class="table table-bordered mt-3">
        <thead class="table-dark">
            <tr><th>ID</th><th>Name</th><th>Email</th><th>Role</th></tr>
        </thead>
        <tbody>
            <c:forEach var="emp" items="${listUser}">
                <tr>
                    <td>${emp.id}</td><td>${emp.name}</td><td>${emp.email}</td><td>${emp.role}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>