<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${not empty unite ? "Modifier une unité" : "Ajouter une unité"} | PropertyManager</title>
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
            max-width: 900px;
            margin: 0 auto;
            padding: 0 20px;
        }

        .header {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            margin-bottom: 30px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.3);
            text-align: center;
        }

        .header h1 {
            color: #2c3e50;
            font-size: 2.8rem;
            font-weight: 300;
            margin-bottom: 15px;
        }

        .header p {
            color: #7f8c8d;
            font-size: 1.2rem;
        }

        .form-card {
            background: rgba(255, 255, 255, 0.98);
            backdrop-filter: blur(15px);
            border-radius: 20px;
            padding: 50px;
            box-shadow: 0 15px 50px rgba(0, 0, 0, 0.12);
            border: 1px solid rgba(255, 255, 255, 0.3);
            margin-bottom: 20px;
            position: relative;
        }

        .form-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, #00b894, #00cec9, #74b9ff, #a29bfe);
            border-radius: 20px 20px 0 0;
        }

        /* Messages */
        .alert {
            padding: 18px 24px;
            border-radius: 15px;
            margin-bottom: 30px;
            border-left: 5px solid;
            font-weight: 500;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
        }

        .alert-error {
            background: linear-gradient(135deg, #fff5f5, #fed7d7);
            color: #c53030;
            border-left-color: #e53e3e;
        }

        /* Form styling */
        .form-group {
            margin-bottom: 28px;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 25px;
        }

        .form-label {
            display: block;
            margin-bottom: 10px;
            font-weight: 600;
            color: #2c3e50;
            font-size: 1rem;
            letter-spacing: 0.3px;
            text-transform: uppercase;
            font-size: 0.85rem;
        }

        .form-input,
        .form-select {
            width: 100%;
            padding: 16px 20px;
            border: 2px solid #e9ecef;
            border-radius: 15px;
            font-size: 1.1rem;
            background: white;
            color: #2c3e50;
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            font-family: inherit;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }

        .form-input:focus,
        .form-select:focus {
            outline: none;
            border-color: #00b894;
            background: #f8fffd;
            box-shadow: 0 0 0 4px rgba(0, 184, 148, 0.1), 0 4px 20px rgba(0, 184, 148, 0.2);
            transform: translateY(-2px);
        }

        .form-input:hover,
        .form-select:hover {
            border-color: #74b9ff;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        .form-select {
            background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%2300b894' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6,9 12,15 18,9'%3e%3c/polyline%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right 18px center;
            background-size: 22px;
            padding-right: 55px;
            cursor: pointer;
        }

        /* Checkbox styling */
        .checkbox-container {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 16px 20px;
            border: 2px solid #e9ecef;
            border-radius: 15px;
            background: white;
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            cursor: pointer;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }

        .checkbox-container:hover {
            border-color: #00b894;
            background: #f8fffd;
            transform: translateY(-1px);
            box-shadow: 0 4px 15px rgba(0, 184, 148, 0.1);
        }

        .checkbox-container input[type="checkbox"] {
            width: 24px;
            height: 24px;
            accent-color: #00b894;
            cursor: pointer;
            transform: scale(1.2);
        }

        .checkbox-label {
            font-weight: 500;
            color: #2c3e50;
            cursor: pointer;
            flex: 1;
            font-size: 1.1rem;
        }

        /* Input number special styling */
        .form-input[type="number"] {
            -moz-appearance: textfield;
        }

        .form-input[type="number"]::-webkit-outer-spin-button,
        .form-input[type="number"]::-webkit-inner-spin-button {
            -webkit-appearance: none;
            margin: 0;
        }

        /* Currency and unit indicators */
        .input-with-unit {
            position: relative;
        }

        .input-unit {
            position: absolute;
            right: 18px;
            top: 50%;
            transform: translateY(-50%);
            color: #00b894;
            font-weight: 700;
            pointer-events: none;
            font-size: 1rem;
        }

        .input-with-unit .form-input {
            padding-right: 60px;
        }

        /* Buttons */
        .btn-group {
            display: flex;
            gap: 20px;
            margin-top: 40px;
            justify-content: center;
        }

        .btn {
            padding: 16px 35px;
            border-radius: 15px;
            font-size: 1.1rem;
            font-weight: 600;
            text-decoration: none;
            border: none;
            cursor: pointer;
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            display: inline-flex;
            align-items: center;
            gap: 10px;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.15);
            min-width: 160px;
            justify-content: center;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            font-size: 0.95rem;
        }

        .btn-primary {
            background: linear-gradient(135deg, #00b894 0%, #00cec9 100%);
            color: white;
            position: relative;
            overflow: hidden;
        }

        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(0, 184, 148, 0.4);
        }

        .btn-secondary {
            background: linear-gradient(135deg, #636e72 0%, #2d3436 100%);
            color: white;
        }

        .btn-secondary:hover {
            background: linear-gradient(135deg, #2d3436 0%, #636e72 100%);
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(45, 52, 54, 0.4);
            text-decoration: none;
            color: white;
        }

        /* Validation styling */
        .form-input:valid:not(:focus):not(:placeholder-shown) {
            border-color: #00b894;
            background: #f0fff4;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .container {
                padding: 0 15px;
            }

            .header h1 {
                font-size: 2.2rem;
            }

            .header,
            .form-card {
                padding: 30px;
            }

            .form-row {
                grid-template-columns: 1fr;
                gap: 20px;
            }

            .btn-group {
                flex-direction: column;
            }

            .btn {
                width: 100%;
            }
        }

        /* Form section headers */
        .form-section {
            margin-bottom: 35px;
        }

        .section-title {
            font-size: 1.4rem;
            font-weight: 700;
            color: #2c3e50;
            margin-bottom: 25px;
            padding-bottom: 12px;
            border-bottom: 3px solid;
            border-image: linear-gradient(90deg, #00b894, #00cec9) 1;
            display: flex;
            align-items: center;
            gap: 12px;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-size: 1.1rem;
        }

        /* Enhanced placeholder styling */
        .form-input::placeholder {
            color: #a0a8b0;
            font-style: italic;
        }

        .form-input:focus::placeholder {
            color: #c5c9cc;
            transform: translateY(-2px);
            transition: all 0.3s ease;
        }
    </style>
</head>
<body>
<div class="container">
    <!-- Header -->
    <div class="header">
        <h1>${not empty unite ? "Modifier l'unité" : "Nouvelle unité"}</h1>
        <p>${not empty unite ? "Modifiez les informations de cette unité" : "Créez une nouvelle unité de location"}</p>
        </div>

        <!-- Form Card -->
        <div class="form-card">
        <!-- Messages d'erreur -->
        <c:if test="${not empty error}">
        <div class="alert alert-error">
        ${error}
        </div>
        </c:if>

        <!-- Formulaire -->
        <form action="unite" method="post" id="uniteForm">
        <input type="hidden" name="action" value="${not empty unite ? 'update' : 'save'}"/>
        <c:if test="${not empty unite}">
        <input type="hidden" name="id" value="${unite.id}"/>
        </c:if>

        <!-- Section informations de base -->
        <div class="form-section">
                <div class="section-title">Informations de base</div>

        <div class="form-row">
        <div class="form-group">
        <label class="form-label" for="numero">Numéro d'unité</label>
        <input type="text"
        id="numero"
        name="numero"
        class="form-input"
        value="${unite.numero}"
        placeholder="Ex: A101, B23..."
                required/>
                </div>

                <div class="form-group">
                        <label class="form-label" for="nombrePieces">Nombre de pièces</label>
                <input type="number"
                id="nombrePieces"
                name="nombrePieces"
                        class="form-input"
                        value="${unite.nombrePieces}"
                        min="1"
                max="20"
                placeholder="Ex: 3"
                required/>
                </div>
                </div>

                <div class="form-group">
                <label class="form-label" for="superficie">Superficie</label>
                <div class="input-with-unit">
                <input type="number"
        id="superficie"
                name="superficie"
                class="form-input"
                value="${unite.superficie}"
                step="0.01"
                min="10"
                max="1000"
                placeholder="Ex: 85.5"
                required/>
                <span class="input-unit">m²</span>
                </div>
                </div>
                </div>

                <!-- Section financière -->
                <div class="form-section">
                <div class="section-title">Informations financières</div>

                <div class="form-group">
                <label class="form-label" for="loyerMensuel">Loyer mensuel</label>
                <div class="input-with-unit">
        <input type="number"
        id="loyerMensuel"
        name="loyerMensuel"
        class="form-input"
        value="${unite.loyerMensuel}"
        step="0.01"
        min="50000"
        max="5000000"
        placeholder="Ex: 850000"
                required/>
                <span class="input-unit">FCFA</span>
        </div>
        </div>

        <div class="form-group">
        <label class="form-label">Disponibilité</label>
        <div class="checkbox-container">
        <input type="checkbox"
        id="disponibilite"
        name="disponibilite"
        <c:if test="${unite.disponibilite || empty unite}">checked</c:if>/>
        <label class="checkbox-label" for="disponibilite">
        Cette unité est disponible à la location
        </label>
        </div>
        </div>
                </div>

                <!-- Section localisation -->
        <div class="form-section">
        <div class="section-title">Localisation</div>

        <div class="form-group">
        <label class="form-label" for="immeubleId">Immeuble</label>
        <select name="immeubleId" id="immeubleId" class="form-select" required>
        <option value="">Sélectionnez un immeuble</option>
        <c:forEach items="${immeubles}" var="imm">
        <option value="${imm.id}"
                <c:if test="${unite != null && unite.immeuble.id == imm.id}">selected</c:if>>
        ${imm.nom}
        </option>
        </c:forEach>
                </select>
        </div>
                </div>

                <!-- Boutons d'action -->
        <div class="btn-group">
        <button type="submit" class="btn btn-primary">
        <c:choose>
                <c:when test="${not empty unite}">Modifier</c:when>
        <c:otherwise>Ajouter</c:otherwise>
        </c:choose>
        </button>
        <a href="unite?action=list" class="btn btn-secondary">
        Retour à la liste
        </a>
        </div>
        </form>
        </div>
        </div>

        </body>
        </html>