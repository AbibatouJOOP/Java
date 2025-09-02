<%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Title</title>
</head>
<body>
<form action="immeuble?action=save" method="post">
    <label for="nom">Nom :</label>
    <input type="text" name="nom" id="nom" required /><br/>

    <label for="adresse">Adresse :</label>
    <input type="text" name="adresse" id="adresse" required /><br/>

    <label for="description">Description :</label>
    <textarea name="description" id="description" required></textarea><br/>

    <label for="proprietaire">Proprietaire :</label>
    <select name="proprietaireId" id="proprietaire">
    <option >choisir le proprietaire</option>
        <c:forEach items="${proprietaires}" var="p">
            <option value="${p.id}">${p.nomComplet} (${p.email})</option>
        </c:forEach>
    </select><br/>
    <label for="equipements">Equipements :</label>
    <select name="equipements" id="equipements" multiple size="5">
            <option value="Ascenseur">Ascenseur</option>
            <option value="Parking">Parking</option>
            <option value="Piscine">Piscine</option>
            <option value="Sécurité 24/7">Sécurité 24/7</option>
            <option value="Salle de sport">Salle de sport</option>
        </select>

    <button type="submit">Enregistrer</button>
</form>
</body>
</html>