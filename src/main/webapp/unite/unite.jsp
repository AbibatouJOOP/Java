<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Unités | PropertyManager</title>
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
            max-width: 1400px;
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
            background: linear-gradient(135deg, #00b894 0%, #00cec9 100%);
            color: white;
            text-decoration: none;
            padding: 12px 24px;
            border-radius: 12px;
            font-weight: 500;
            margin-bottom: 30px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(0, 184, 148, 0.3);
        }

        .add-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(0, 184, 148, 0.4);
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
        .id-badge {
            background: linear-gradient(135deg, #636e72, #2d3436);
            color: white;
            padding: 4px 8px;
            border-radius: 6px;
            font-weight: bold;
            font-size: 0.8rem;
        }

        /* Numéro d'unité */
        .unit-number {
            background: linear-gradient(135deg, #ffeaa7, #fdcb6e);
            color: #2d3436;
            padding: 8px 12px;
            border-radius: 8px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            min-width: 60px;
            justify-content: center;
        }

        /* Spécifications de l'unité */
        .unit-specs {
            display: flex;
            flex-direction: column;
            gap: 4px;
        }

        .spec-item {
            display: flex;
            align-items: center;
            font-size: 0.9rem;
        }

        /* Prix */
        .price {
            font-weight: 700;
            font-size: 1.1rem;
            color: #00b894;
            display: flex;
            align-items: center;
        }

        .price-currency {
            font-size: 0.8rem;
            color: #636e72;
            margin-left: 4px;
        }

        /* Statut de disponibilité */
        .availability-status {
            display: inline-flex;
            align-items: center;
            padding: 6px 12px;
            border-radius: 8px;
            font-size: 0.85rem;
            font-weight: 600;
            gap: 6px;
        }

        .available {
            background: linear-gradient(135deg, #d1f2eb, #a3e4d7);
            color: #0e6655;
        }

        .unavailable {
            background: linear-gradient(135deg, #fadbd8, #f1948a);
            color: #922b21;
        }

        /* Immeuble info */
        .building-info {
            display: flex;
            align-items: center;
            background: linear-gradient(135deg, #e8f4fd, #bee5eb);
            color: #0c5460;
            padding: 8px 12px;
            border-radius: 8px;
            font-weight: 500;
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

        /* Empty state */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #7f8c8d;
        }

        .empty-state h3 {
            margin-bottom: 10px;
            color: #2c3e50;
        }

        /* Responsive */
        @media (max-width: 1200px) {
            th, td {
                padding: 12px 10px;
                font-size: 0.9rem;
            }
        }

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
                font-size: 0.8rem;
            }

            th, td {
                padding: 8px 6px;
            }

            .actions {
                flex-direction: column;
            }

            .unit-specs {
                font-size: 0.8rem;
            }

            .price {
                font-size: 1rem;
            }

            /* Stack table on mobile */
            .table-container {
                display: block;
                overflow-x: auto;
                white-space: nowrap;
            }
        }

        /* Animation */
        .content-card {
            animation: slideIn 0.6s ease-out;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</head>
<body>
<div class="container">
    <!-- Header -->
    <div class="header">
        <h1>Gestion des Unités</h1>
        <p>Administrez vos unités de location et leurs caractéristiques</p>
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
            <a href="?action=add" class="add-btn">
                Ajouter une unité
            </a>
        </c:if>

        <!-- Table -->
        <c:choose>
            <c:when test="${not empty unites}">
                <div class="table-container">
                    <table>
                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>Unité</th>
                            <th>Spécifications</th>
                            <th>Loyer</th>
                            <th>Disponibilité</th>
                            <th>Immeuble</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach items="${unites}" var="u">
                            <tr>
                                <td>
                                    <span class="id-badge">${u.id}</span>
                                </td>
                                <td>
                                    <div class="unit-number">${u.numero}</div>
                                </td>
                                <td>
                                    <div class="unit-specs">
                                        <div class="spec-item">
                                                ${u.nombrePieces} pièce${u.nombrePieces > 1 ? 's' : ''}
                                        </div>
                                        <div class="spec-item">
                                                ${u.superficie} m²
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <div class="price">
                                            ${u.loyerMensuel}
                                        <span class="price-currency">f/mois</span>
                                    </div>
                                </td>
                                <td>
                                    <div class="availability-status ${u.disponibilite ? 'available' : 'unavailable'}">
                                            ${u.disponibilite ? 'Disponible' : 'Occupée'}
                                    </div>
                                </td>
                                <td>
                                    <div class="building-info">
                                            ${u.immeuble.nom}
                                    </div>
                                </td>
                                <td>
                                    <div class="actions">
                                        <c:if test="${sessionScope.user.role == 'ADMIN' || sessionScope.user.role == 'PROPRIETAIRE'}">
                                            <a href="?action=edit&id=${u.id}" class="btn btn-edit">
                                                Modifier
                                            </a>
                                            <a href="?action=delete&id=${u.id}"
                                               class="btn btn-delete"
                                               onclick="return confirm('Voulez-vous vraiment supprimer cette unité ? Cette action est irréversible.');">
                                                Supprimer
                                            </a>
                                        </c:if>
                                        <c:if test="${sessionScope.user.role == 'LOCATAIRE' && u.disponibilite}">
                                            <a href="demande?action=add" class="btn btn-edit">
                                                Demandes de location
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
                    <h3>Aucune unité enregistrée</h3>
                    <p>Commencez par créer votre première unité de location</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>
</body>
</html>