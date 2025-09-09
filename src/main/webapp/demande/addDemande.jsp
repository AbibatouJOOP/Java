<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Nouvelle Demande | PropertyManager</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f5f6fa; margin: 0; padding: 20px; }
        .container { max-width: 600px; margin: auto; background: #fff; padding: 30px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
        h1 { text-align: center; color: #2c3e50; margin-bottom: 20px; }
        label { font-weight: bold; margin-bottom: 8px; display: block; }
        select, input { width: 100%; padding: 10px; margin-bottom: 20px; border: 1px solid #ccc; border-radius: 8px; }
        button { background: #3498db; color: white; padding: 12px; border: none; border-radius: 8px; cursor: pointer; width: 100%; font-size: 1rem; }
        button:hover { background: #2980b9; }
    </style>
</head>
<body>
<div class="container">
    <h1>Faire une Demande de Location</h1>

    <form action="demande" method="post">
        <input type="hidden" name="action" value="save"/>

        <label for="uniteId">Choisissez une unité :</label>
        <select name="uniteId" id="uniteId" required>
            <c:forEach items="${unites}" var="u">
                <option value="${u.id}">Unité ${u.numero} - ${u.immeuble.nom} (${u.loyerMensuel} FCFA/mois)</option>
            </c:forEach>
        </select>

        <button type="submit">Envoyer la demande</button>
    </form>
</div>
</body>
</html>
