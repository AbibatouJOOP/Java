<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${paiement != null ? "Modifier un paiement" : "Ajouter un paiement"} | PropertyManager</title>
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
            padding: 20px 0;
        }

        .container {
            max-width: 800px;
            margin: 0 auto;
            padding: 0 20px;
        }

        .header {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            text-align: center;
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

        .form-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            padding: 40px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            margin-bottom: 20px;
        }

        /* Messages */
        .alert {
            padding: 15px 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            border-left: 4px solid;
            font-weight: 500;
        }

        .alert-error {
            background: linear-gradient(135deg, #f8d7da, #f1b0b7);
            color: #721c24;
            border-left-color: #dc3545;
        }

        /* Status Info */
        .status-info {
            background: linear-gradient(135deg, #e3f2fd, #bbdefb);
            border: 2px solid #2196f3;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .status-info strong {
            color: #1976d2;
            font-size: 1.1rem;
        }

        .status-text {
            color: #1565c0;
            font-weight: 600;
        }

        /* Form styling */
        .form-group {
            margin-bottom: 25px;
        }

        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #2c3e50;
            font-size: 0.95rem;
            letter-spacing: 0.3px;
        }

        .form-input,
        .form-select {
            width: 100%;
            padding: 14px 18px;
            border: 2px solid #e9ecef;
            border-radius: 12px;
            font-size: 1rem;
            background: white;
            color: #2c3e50;
            transition: all 0.3s ease;
            font-family: inherit;
        }

        .form-input:focus,
        .form-select:focus {
            outline: none;
            border-color: #667eea;
            background: #f8f9ff;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
            transform: translateY(-1px);
        }

        .form-select {
            background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%236c757d' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6,9 12,15 18,9'%3e%3c/polyline%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right 15px center;
            background-size: 20px;
            padding-right: 50px;
            cursor: pointer;
        }

        .form-select option {
            padding: 10px;
            background: white;
            color: #2c3e50;
        }

        /* Special styling for amount input */
        .amount-wrapper {
            position: relative;
        }

        .amount-wrapper::after {
            content: "€";
            position: absolute;
            right: 18px;
            top: 50%;
            transform: translateY(-50%);
            color: #667eea;
            font-weight: bold;
            font-size: 1.1rem;
            z-index: 2;
            pointer-events: none;
        }

        .form-input[type="number"] {
            padding-right: 40px;
        }

        /* Form row for related fields */
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        /* Buttons */
        .btn-group {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            justify-content: center;
        }

        .btn {
            padding: 14px 30px;
            border-radius: 12px;
            font-size: 1rem;
            font-weight: 600;
            text-decoration: none;
            border: none;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            min-width: 140px;
            justify-content: center;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
        }

        .btn-secondary {
            background: linear-gradient(135deg, #95a5a6 0%, #7f8c8d 100%);
            color: white;
        }

        .btn-secondary:hover {
            background: linear-gradient(135deg, #7f8c8d 0%, #95a5a6 100%);
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(127, 140, 141, 0.4);
            text-decoration: none;
            color: white;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .container {
                padding: 0 15px;
            }

            .header h1 {
                font-size: 2rem;
            }

            .header,
            .form-card {
                padding: 25px;
            }

            .form-row {
                grid-template-columns: 1fr;
                gap: 15px;
            }

            .btn-group {
                flex-direction: column;
            }

            .btn {
                width: 100%;
            }

            .status-info {
                flex-direction: column;
                text-align: center;
            }
        }

        /* Validation styling */
        .form-input:invalid {
            border-color: #e74c3c;
            background: #fdf2f2;
        }

        .form-input:valid {
            border-color: #27ae60;
        }

        /* Input number styling */
        .form-input[type="number"]::-webkit-outer-spin-button,
        .form-input[type="number"]::-webkit-inner-spin-button {
            -webkit-appearance: none;
            margin: 0;
        }

        .form-input[type="number"] {
            -moz-appearance: textfield;
        }
    </style>
</head>
<body>
<div class="container">
    <!-- Header -->
    <div class="header">
        <h1>${paiement != null ? "Modifier un paiement" : "Nouveau paiement"}</h1>
        <p>${paiement != null ? "Modifiez les informations de ce paiement" : "Enregistrez un nouveau paiement de loyer"}</p>
    </div>

    <!-- Form Card -->
    <div class="form-card">
        <!-- Messages d'erreur -->
        <c:if test="${not empty error}">
            <div class="alert alert-error">
                    ${error}
            </div>
        </c:if>

        <!-- Affichage du statut actuel pour modification -->
        <c:if test="${not empty paiement}">
            <div class="status-info">
                <div>
                    <strong>Statut actuel :</strong>
                    <span class="status-text">${paiement.statut}</span>
                </div>
            </div>
        </c:if>

        <!-- Formulaire -->
        <form method="post" action="paiement">
            <input type="hidden" name="action" value="${paiement != null ? 'update' : 'save'}"/>
            <c:if test="${paiement != null}">
                <input type="hidden" name="id" value="${paiement.id}"/>
            </c:if>

            <!-- Montant et Date -->
            <div class="form-row">
                <div class="form-group">
                    <label class="form-label" for="montantPayer">Montant du paiement</label>
                    <div class="amount-wrapper">
                        <input type="number"
                               id="montantPayer"
                               name="montantPayer"
                               class="form-input"
                               value="${paiement != null ? paiement.montantPayer : ''}"
                               step="0.01"
                               min="0"
                               placeholder="0.00"
                               required/>
                    </div>
                </div>

                <div class="form-group">
                    <label class="form-label" for="datePaiement">Date du paiement</label>
                    <input type="date"
                           id="datePaiement"
                           name="datePaiement"
                           class="form-input"
                           value="${paiement != null ? paiement.datePaiement : ''}"
                           required/>
                </div>
            </div>

            <!-- Sélection de la location -->
            <div class="form-group">
                <label class="form-label" for="locationId">Contrat de location</label>
                <select name="locationId" id="locationId" class="form-select" required>
                    <option value="">Choisissez un contrat de location</option>
                    <c:forEach items="${locations}" var="l">
                        <option value="${l.id}"
                                <c:if test="${paiement != null && paiement.location.id == l.id}">selected</c:if>>
                                ${l.locataire.nomComplet} - ${l.unite.numero} (${l.unite.immeuble.nom}) | Du ${l.dateDebut} au ${l.dateFin}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <!-- Boutons d'action -->
            <div class="btn-group">
                <button type="submit" class="btn btn-primary">
                    ${paiement != null ? "Mettre à jour" : "Enregistrer"}
                </button>
                <a href="paiement?action=list" class="btn btn-secondary">
                    Retour à la liste
                </a>
            </div>
        </form>
    </div>
</div>
</body>
</html>