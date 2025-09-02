<%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Title</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
</head>
<body>
<a href="?action=add" class="btn btn-success">Add</a>
<table border="1" width="90%" class="table table-bordered">
    <tr>
        <th>Id</th>
        <th>NomComplet</th>
        <th>Email</th>
        <th>tel</th>
        <th>Actions</th>
    </tr>

<c:forEach items="${users}" var="u">
    <tr>
        <td>${u.id}</td>
        <td>${u.nomComplet}</td>
        <td>${u.email}</td>
        <td>${u.role}</td>
        <td>
            <a href="?action=delete&id=${u.id}" class="btn btn-danger">Delete</a>
            <a href="?action=edit&id=${u.id}" class="btn btn-primary">Update</a>
        </td>
    </tr>
</c:forEach>
</table>

</body>
</html>