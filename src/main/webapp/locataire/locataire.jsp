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
        <th>Adresse</th>
        <th>tel</th>
        <th>Actions</th>
    </tr>

<c:forEach items="${locataires}" var="l">
    <tr>
        <td>${l.id}</td>
        <td>${l.nomComplet}</td>
        <td>${l.email}</td>
        <td>${l.adresse}</td>
        <td>${l.telephone}</td>
        <td>
            <a href="?action=delete&id=${l.id}" class="btn btn-danger">Delete</a>
            <a href="?action=edit&id=${l.id}" class="btn btn-primary">Update</a>
        </td>
    </tr>
</c:forEach>
</table>

</body>
</html>