<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Locations | PropertyManager</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            color: #2c3e50;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }

        .header {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .header h1 {
            color: #2c3e50;
            font-size: 2.5rem;
            font-weight: 300;
            margin-bottom: 10px;
        }

        .header p {
            color: #7f8c8d;
            font-size: 1.1rem;
        }

        .content-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            padding: 30px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        /* Messages */
        .alert {
            padding: 15px 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            border-left: 4px solid;
            font-weight: 500;
        }

        .alert-success {
            background: linear-gradient(135deg, #d4edda, #c3e6cb);
            color: #155724;
            border-left-color: #28a745;
        }

        .alert-error {
            background: linear-gradient(135deg, #f8d7da, #f1b0b7);
            color: #721c24;
            border-left-color: #dc3545;
        }

        /* Bouton d'ajout */
        .add-btn {
            display: inline-flex;
            align-items: center;
            background: linear-gradient(135deg, #e17055 0%, #d63031 100%);
            color: white;
            text-decoration: none;
            padding: 12px 24px;
            border-radius: 12px;
            font-weight: 500;
            margin-bottom: 30px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(225, 112, 85, 0.3);
        }

        .add-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(225, 112, 85, 0.4);
            color: white;
            text-decoration: none;
        }

        /* Table */
        .table-container {
            overflow-x: auto;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 12px;
            overflow: hidden;
        }

        th {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 18px 15px;
            text-align: left;
            font-weight: 500;
            font-size: 0.95rem;
            letter-spacing: 0.5px;
        }

        td {
            padding: 15px;
            border-bottom: 1px solid #ecf0f1;
            vertical-align: middle;
        }

        tr:nth-child(even) {
            background-color: #f8f9fa;
        }

        tr:hover {
            background-color: #e3f2fd;
            transition: background-color 0.3s ease;
        }

        /* Date styling */
        .date-info {
            display: flex;
            flex-direction: column;
            gap: 4px;
        }

        .date-start {
            color: #00b894;
            font-weight: 600;
            font-size: 0.9rem;
        }

        .date-end {
            color: #e17055;
            font-size: 0.85rem;
        }

        /* Locataire info */
        .locataire-info {
            display: flex;
            align-items: center;
        }

        .locataire-avatar {
            width: 35px;
            height: 35px;
            border-radius: 50%;
            background: linear-gradient(135deg, #74b9ff, #0984e3);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
            margin-right: 10px;
            font-size: 0.8rem;
        }

        .locataire-name {
            font-weight: 600;
            color: #2c3e50;
        }

        /* Unité info */
        .unite-info {
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #ffeaa7, #fdcb6e);
            color: #2d3436;
            padding: 8px 12px;
            border-radius: 8px;
            font-weight: 600;
            min-width: 60px;
        }

        /* Actions */
        .actions {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 8px 16px;
            border-radius: 8px;
            text-decoration: none;
            font-size: 0.85rem;
            font-weight: 500;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .btn-edit {
            background: linear-gradient(135deg, #ffeaa7, #fdcb6e);
            color: #2d3436;
        }

        .btn-edit:hover {
            background: linear-gradient(135deg, #fdcb6e, #e17055);
            transform: translateY(-1px);
            color: #2d3436;
            text-decoration: none;
        }

        .btn-delete {
            background: linear-gradient(135deg, #ff7675, #d63031);
            color: white;
        }

        .btn-delete:hover {
            background: linear-gradient(135deg, #d63031, #74b9ff);
            transform: translateY(-1px);
            color: white;
            text-decoration: none;
        }

        /* Status badges */
        .status {
            display: inline-flex;
            align-items: center;
            padding: 4px 8px;
            border-radius: 6px;
            font-size: 0.75rem;
            font-weight: 500;
            margin-top: 4px;
        }

        .status-active {
            background: linear-gradient(135deg, #d1f2eb, #a3e4d7);
            color: #0e6655;
        }

        .status-expired {
            background: linear-gradient(135deg, #fadbd8, #f1948a);
            color: #922b21;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .container {
                padding: 15px;
            }

            .header h1 {
                font-size: 2rem;
            }

            .header, .content-card {
                padding: 20px;
            }

            table {
                font-size: 0.9rem;
            }

            th, td {
                padding: 10px 8px;
            }

            .actions {
                flex-direction: column;
            }

            .date-info {
                font-size: 0.8rem;
            }

            .locataire-info {
                flex-direction: column;
                align-items: flex-start;
                gap: 8px;
            }
        }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #7f8c8d;
        }

        .empty-state h3 {
            margin-bottom: 10px;
            color: #2c3e50;
        }
    </style>
</head>
<body>
<div class="container">
    <!-- Header -->
    <div class="header">
        <h1>Gestion des Locations</h1>
        <p>Administrez les contrats de location et leur suivi</p>
    </div>

    <div class="content-card">
        <!-- Messages -->
        <c:if test="${not empty success}">
            <div class="alert alert-success">
                    ${success}
            </div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-error">
                    ${error}
            </div>
        </c:if>

        <!-- Bouton d'ajout -->
        <c:if test="${sessionScope.user.role == 'ADMIN' || sessionScope.user.role == 'PROPRIETAIRE'}">
            <a href="location?action=add" class="add-btn">Ajouter une Location</a>
        </c:if>
        <c:if test="${sessionScope.user.role == 'ADMIN'}">
            <a href="location?action=rapportGlobal" class="add-btn">
                Télécharger Rapport Global (Toutes les locations)
            </a>
        </c:if>

        <c:if test="${sessionScope.user.role == 'PROPRIETAIRE'}">
            <a href="location?action=rapportProprietaire" class="add-btn">
                Télécharger Mon Rapport de Locations
            </a>
        </c:if>

        <!-- Table -->
        <c:choose>
            <c:when test="${not empty locations}">
                <div class="table-container">
                    <table>
                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>Période</th>
                            <th>Locataire</th>
                            <th>Unité</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach items="${locations}" var="loc">
                            <tr>
                                <td><strong>#${loc.id}</strong></td>
                                <td>
                                    <div class="date-info">
                                        <div class="date-start">
                                            <fmt:formatDate value="${loc.dateDebut}" pattern="dd/MM/yyyy"/>
                                        </div>
                                        <div class="date-end">
                                            <fmt:formatDate value="${loc.dateFin}" pattern="dd/MM/yyyy"/>
                                        </div>
                                        <c:set var="now" value="<%=new java.util.Date()%>" />
                                        <div class="status ${loc.dateFin.before(now) ? 'status-expired' : 'status-active'}">
                                                ${loc.dateFin.before(now) ? 'Expiré' : 'Actif'}
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <div class="locataire-info">
                                        <div class="locataire-avatar">
                                                ${loc.locataire.nomComplet.substring(0,1).toUpperCase()}
                                        </div>
                                        <div class="locataire-name">${loc.locataire.nomComplet}</div>
                                    </div>
                                </td>
                                <td>
                                    <div class="unite-info">
                                            ${loc.unite.numero} ${loc.unite.immeuble.nom}
                                    </div>
                                </td>
                                <td>
                                    <div class="actions">
                                        <c:if test="${sessionScope.user.role == 'ADMIN' || sessionScope.user.role == 'PROPRIETAIRE'}">
                                            <a href="location?action=edit&id=${loc.id}" class="btn btn-edit">
                                                Modifier
                                            </a>
                                            <a href="location?action=delete&id=${loc.id}"
                                               class="btn btn-delete"
                                               onclick="return confirm('Voulez-vous vraiment supprimer cette location ? Cette action est irréversible.');">
                                                Supprimer
                                            </a>
                                        </c:if>
                                        <c:if test="${sessionScope.user.role == 'ADMIN' || sessionScope.user.role == 'PROPRIETAIRE'}">
                                            <a href="location?action=recu&id=${loc.id}" class="btn btn-edit" target="_blank">
                                                Télécharger Rapport
                                            </a>
                                        </c:if>

                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:when>
            <c:otherwise>
                <div class="empty-state">
                    <h3>Aucune location enregistrée</h3>
                    <p>Commencez par créer votre première location</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>
</body>
</html>