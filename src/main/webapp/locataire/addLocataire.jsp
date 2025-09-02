<%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Title</title>
</head>
<body>
<form action="?action=save" method="post">
    Nom complet: <input type="text" name="nomComplet"/><br/>
    email: <input type="text" name="email"/><br/>
    adresse: <input type="text" name="adresse"/><br/>
    password: <input type="text" name="password"/><br/>
    telephone: <input type="text" name="tel"/><br/>
    <input type="submit" value="Enregistrer"/>
</form>


</body>
</html>