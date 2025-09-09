<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Demandes de Location | PropertyManager</title>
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
            background: linear-gradient(135deg, #74b9ff 0%, #0984e3 100%);
            color: white;
            text-decoration: none;
            padding: 12px 24px;
            border-radius: 12px;
            font-weight: 500;
            margin-bottom: 30px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(116, 185, 255, 0.3);
        }

        .add-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(116, 185, 255, 0.4);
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

        /* ID styling */
        .demande-id {
            font-weight: 700;
            color: #667eea;
            font-size: 0.95rem;
        }

        /* Date styling */
        .date-demande {
            display: flex;
            align-items: center;
            color: #00b894;
            font-weight: 600;
            font-size: 0.9rem;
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
            flex-direction: column;
            gap: 4px;
        }

        .unite-numero {
            display: flex;
            align-items: center;
            background: linear-gradient(135deg, #ffeaa7, #fdcb6e);
            color: #2d3436;
            padding: 6px 10px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 0.85rem;
            width: fit-content;
        }

        .immeuble-name {
            color: #636e72;
            font-size: 0.8rem;
            font-style: italic;
        }

        /* Status badges */
        .status-badge {
            display: inline-flex;
            align-items: center;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            gap: 6px;
        }

        .status-en-attente {
            background: linear-gradient(135deg, #fff3cd, #ffeaa7);
            color: #856404;
        }

        .status-validee {
            background: linear-gradient(135deg, #d4edda, #a3e4d7);
            color: #155724;
        }

        .status-refusee {
            background: linear-gradient(135deg, #f8d7da, #f1b0b7);
            color: #721c24;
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

        .btn-validate {
            background: linear-gradient(135deg, #00b894, #00a085);
            color: white;
        }

        .btn-validate:hover {
            background: linear-gradient(135deg, #00a085, #00b894);
            transform: translateY(-1px);
            color: white;
            text-decoration: none;
            box-shadow: 0 4px 12px rgba(0, 184, 148, 0.3);
        }

        .btn-refuse {
            background: linear-gradient(135deg, #ff7675, #d63031);
            color: white;
        }

        .btn-refuse:hover {
            background: linear-gradient(135deg, #d63031, #ff7675);
            transform: translateY(-1px);
            color: white;
            text-decoration: none;
            box-shadow: 0 4px 12px rgba(214, 48, 49, 0.3);
        }

        .btn-delete {
            background: linear-gradient(135deg, #fd79a8, #e84393);
            color: white;
        }

        .btn-delete:hover {
            background: linear-gradient(135deg, #e84393, #fd79a8);
            transform: translateY(-1px);
            color: white;
            text-decoration: none;
            box-shadow: 0 4px 12px rgba(232, 67, 147, 0.3);
        }

        /* Empty state */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #7f8c8d;
        }

        .empty-state h3 {
            margin-bottom: 10px;
            color: #2c3e50;
            font-size: 1.5rem;
        }

        .empty-state p {
            font-size: 1.1rem;
            margin-bottom: 20px;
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
                gap: 6px;
            }

            .locataire-info {
                flex-direction: column;
                align-items: flex-start;
                gap: 8px;
            }

            .unite-info {
                align-items: flex-start;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <!-- Header -->
    <div class="header">
        <h1>Demandes de Location</h1>
        <p>Gérez et suivez toutes les demandes de location en cours</p>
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
        <c:if test="${sessionScope.user.role == 'LOCATAIRE'}">
            <a href="demande?action=add" class="add-btn">Nouvelle Demande</a>
        </c:if>

        <!-- Table -->
        <c:choose>
            <c:when test="${not empty demandes}">
                <div class="table-container">
                    <table>
                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>Locataire</th>
                            <th>Propriété</th>
                            <th>Date Demande</th>
                            <th>Statut</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach items="${demandes}" var="d">
                            <tr>
                                <td>
                                    <div class="demande-id">#${d.id}</div>
                                </td>
                                <td>
                                    <div class="locataire-info">
                                        <div class="locataire-avatar">
                                                ${d.locataire.nomComplet.substring(0,1).toUpperCase()}
                                        </div>
                                        <div class="locataire-name">${d.locataire.nomComplet}</div>
                                    </div>
                                </td>
                                <td>
                                    <div class="unite-info">
                                        <div class="unite-numero">${d.unite.numero}</div>
                                        <div class="immeuble-name">${d.unite.immeuble.nom}</div>
                                    </div>
                                </td>
                                <td>
                                    <div class="date-demande">
                                        <fmt:formatDate value="${d.dateDemande}" pattern="dd/MM/yyyy"/>
                                    </div>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${d.statut == 'EN ATTENTE'}">
                                            <span class="status-badge status-en-attente">
                                                En attente
                                            </span>
                                        </c:when>
                                        <c:when test="${d.statut == 'VALIDÉE'}">
                                            <span class="status-badge status-validee">
                                                Validée
                                            </span>
                                        </c:when>
                                        <c:when test="${d.statut == 'REFUSÉE'}">
                                            <span class="status-badge status-refusee">
                                                Refusée
                                            </span>
                                        </c:when>
                                    </c:choose>
                                </td>
                                <td>
                                    <div class="actions">
                                        <c:if test="${sessionScope.user.role == 'ADMIN' || sessionScope.user.role == 'PROPRIETAIRE'}">
                                            <!-- Si la demande est en attente, on peut autoriser ou refuser -->
                                            <c:if test="${d.statut == 'EN ATTENTE'}">
                                                <a href="location?action=create&demandeId=${d.id}&locataireId=${d.locataire.id}&uniteId=${d.unite.id}" class="btn btn-validate">
                                                    Autoriser
                                                </a>
                                                <a href="demande?action=refuser&id=${d.id}" class="btn btn-refuse">Refuser</a>
                                            </c:if>

                                            <!-- Si la demande est refusée, on peut seulement l'autoriser -->
                                            <c:if test="${d.statut == 'REFUSÉE'}">
                                                <a href="location?action=create&demandeId=${d.id}&locataireId=${d.locataire.id}&uniteId=${d.unite.id}" class="btn btn-validate">
                                                    Autoriser
                                                </a>
                                            </c:if>

                                            <!-- Si la demande est validée, on peut seulement la refuser -->
                                            <c:if test="${d.statut == 'VALIDÉE'}">
                                                <a href="demande?action=refuser&id=${d.id}" class="btn btn-refuse">Refuser</a>
                                            </c:if>
                                        </c:if>

                                        <!-- Le bouton supprimer n'est visible que si la demande n'est pas validée -->
                                        <c:if test="${d.statut != 'VALIDÉE'}">
                                            <a href="demande?action=delete&id=${d.id}" class="btn btn-delete"
                                               onclick="return confirm('Supprimer cette demande ?');">Supprimer</a>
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
                    <h3>Aucune demande trouvée</h3>
                    <p>Il n'y a actuellement aucune demande de location</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

</body>
</html>