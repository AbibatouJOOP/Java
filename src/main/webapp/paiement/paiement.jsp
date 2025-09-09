<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Paiements | PropertyManager</title>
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

        /* Montant styling */
        .montant {
            font-weight: 700;
            font-size: 1.1rem;
            color: #00b894;
        }

        .montant::after {
            content: " €";
            font-size: 0.9rem;
            color: #636e72;
        }

        /* Date styling */
        .date {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #2c3e50;
            font-weight: 500;
        }

        /* Statut badges */
        .statut-badge {
            display: inline-flex;
            align-items: center;
            padding: 6px 12px;
            border-radius: 8px;
            font-size: 0.8rem;
            font-weight: 600;
            gap: 6px;
            text-transform: uppercase;
        }

        .statut-paye {
            background: linear-gradient(135deg, #00b894, #00cec9);
            color: white;
        }

        .statut-impaye {
            background: linear-gradient(135deg, #e17055, #d63031);
            color: white;
        }

        .statut-en-attente {
            background: linear-gradient(135deg, #fdcb6e, #e17055);
            color: #2d3436;
        }

        /* Location info */
        .location-info {
            display: flex;
            flex-direction: column;
            gap: 5px;
        }

        .locataire-name {
            font-weight: 600;
            color: #2c3e50;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .period-info {
            font-size: 0.85rem;
            color: #7f8c8d;
            display: flex;
            align-items: center;
            gap: 6px;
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
        @media (max-width: 1024px) {
            th, td {
                padding: 12px 10px;
                font-size: 0.9rem;
            }

            .location-info {
                font-size: 0.85rem;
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

            .location-info {
                gap: 2px;
            }

            .table-container {
                overflow-x: auto;
                white-space: nowrap;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <!-- Header -->
    <div class="header">
        <h1>Gestion des Paiements</h1>
        <p>Suivez et gérez tous les paiements de vos locations</p>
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

        <!-- Boutons d'ajout -->
        <c:if test="${sessionScope.user.role == 'ADMIN' || sessionScope.user.role == 'PROPRIETAIRE'}">
            <a href="?action=add" class="add-btn">
                Nouveau paiement
            </a>
        </c:if>

        <c:if test="${sessionScope.user.role == 'ADMIN'}">
            <a href="paiement/rapport" class="btn btn-edit" target="_blank">
                Télécharger Rapport Global
            </a>
        </c:if>

        <c:if test="${sessionScope.user.role == 'PROPRIETAIRE'}">
            <a href="paiement/rapport" class="btn btn-edit" target="_blank">
                Télécharger Rapport de Mes Paiements
            </a>
        </c:if>

        <!-- Table -->
        <c:choose>
            <c:when test="${not empty paiements}">
                <div class="table-container">
                    <table>
                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>Montant</th>
                            <th>Date Paiement</th>
                            <th>Statut</th>
                            <th>Location</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="p" items="${paiements}">
                            <tr>
                                <td>
                                    <span class="id-badge">#${p.id}</span>
                                </td>
                                <td>
                                    <span class="montant">${p.montantPayer}</span>
                                </td>
                                <td>
                                    <div class="date">${p.datePaiement}</div>
                                </td>
                                <td>
                                    <div class="statut-badge statut-${p.statut.toLowerCase().replace(' ', '-').replace('é', 'e')}">
                                            ${p.statut}
                                    </div>
                                </td>
                                <td>
                                    <div class="location-info">
                                        <div class="locataire-name">${p.location.locataire.nomComplet}</div>
                                        <div class="period-info">Du ${p.location.dateDebut} au ${p.location.dateFin}</div>
                                    </div>
                                </td>
                                <td>
                                    <div class="actions">
                                        <c:if test="${sessionScope.user.role == 'ADMIN' || sessionScope.user.role == 'PROPRIETAIRE'}">
                                            <a href="?action=edit&id=${p.id}" class="btn btn-edit">
                                                Modifier
                                            </a>
                                            <a href="?action=delete&id=${p.id}"
                                               class="btn btn-delete">
                                                Supprimer
                                            </a>
                                        </c:if>
                                        <c:if test="${sessionScope.user.role == 'LOCATAIRE'}">
                                            <a href="paiement?action=recu&id=${p.id}" class="btn btn-edit" target="_blank">
                                                Télécharger Reçu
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
                    <h3>Aucun paiement enregistré</h3>
                    <p>Commencez par enregistrer votre premier paiement</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>
</body>
</html>