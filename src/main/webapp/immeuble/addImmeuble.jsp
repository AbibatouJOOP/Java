<%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>
        <c:if test="${not empty immeuble}">Modifier un immeuble</c:if>
        <c:if test="${empty immeuble}">Ajouter un immeuble</c:if>
        | PropertyManager
    </title>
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
            max-width: 800px;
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
            text-align: center;
        }

        .header h1 {
            color: #2c3e50;
            font-size: 2.2rem;
            font-weight: 300;
            margin-bottom: 10px;
        }

        .header p {
            color: #7f8c8d;
            font-size: 1rem;
        }

        .form-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            padding: 40px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: #2c3e50;
            font-size: 0.95rem;
        }

        .form-control {
            width: 100%;
            padding: 12px 16px;
            border: 2px solid #e1e8ed;
            border-radius: 12px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: white;
        }

        .form-control:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
            transform: translateY(-1px);
        }

        textarea.form-control {
            min-height: 100px;
            resize: vertical;
        }

        select.form-control {
            cursor: pointer;
        }

        /* Checkboxes */
        .checkbox-group {
            margin-top: 10px;
        }

        .checkbox-item {
            display: flex;
            align-items: center;
            margin-bottom: 12px;
            padding: 10px;
            background: #f8f9fa;
            border-radius: 8px;
            transition: all 0.3s ease;
        }

        .checkbox-item:hover {
            background: #e9ecef;
        }

        .checkbox-item input[type="checkbox"] {
            width: 18px;
            height: 18px;
            margin-right: 12px;
            accent-color: #667eea;
        }

        .checkbox-item label {
            margin: 0;
            cursor: pointer;
            flex: 1;
        }

        /* Buttons */
        .form-actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 12px;
            font-size: 1rem;
            font-weight: 500;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s ease;
            min-width: 120px;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
        }

        .btn-secondary {
            background: linear-gradient(135deg, #95a5a6, #7f8c8d);
            color: white;
            box-shadow: 0 4px 15px rgba(149, 165, 166, 0.3);
        }

        .btn-secondary:hover {
            background: linear-gradient(135deg, #7f8c8d, #95a5a6);
            transform: translateY(-2px);
        }

        /* Required field indicator */
        .required {
            color: #e74c3c;
            margin-left: 4px;
        }

        /* Form sections */
        .form-section {
            margin-bottom: 35px;
            padding-bottom: 25px;
            border-bottom: 1px solid #ecf0f1;
        }

        .form-section:last-child {
            border-bottom: none;
            margin-bottom: 0;
        }

        .form-section-title {
            color: #2c3e50;
            font-size: 1.2rem;
            font-weight: 500;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
        }

        .form-section-title::before {
            content: "";
            width: 4px;
            height: 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            margin-right: 12px;
            border-radius: 2px;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .container {
                padding: 15px;
            }

            .header, .form-card {
                padding: 25px;
            }

            .header h1 {
                font-size: 1.8rem;
            }

            .form-actions {
                flex-direction: column;
            }

            .btn {
                width: 100%;
            }
        }

        /* Animation */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .form-card {
            animation: fadeInUp 0.6s ease;
        }
    </style>
</head>
<body>
<div class="container">
    <!-- Header -->
    <div class="header">
        <h1>
            <c:if test="${not empty immeuble}">Modifier un immeuble</c:if>
            <c:if test="${empty immeuble}">Ajouter un immeuble</c:if>
        </h1>
        <p>
            <c:if test="${not empty immeuble}">Mettez à jour les informations de votre propriété</c:if>
            <c:if test="${empty immeuble}">Enregistrez une nouvelle propriété dans votre portefeuille</c:if>
        </p>
    </div>

    <!-- Formulaire -->
    <div class="form-card">
        <form action="immeuble?action=${not empty immeuble ? 'update' : 'save'}" method="post">
            <c:if test="${not empty immeuble}">
                <input type="hidden" name="id" value="${immeuble.id}"/>
            </c:if>

            <!-- Informations générales -->
            <div class="form-section">
                <h3 class="form-section-title">Informations générales</h3>

                <div class="form-group">
                    <label for="nom">Nom de l'immeuble <span class="required">*</span></label>
                    <input type="text"
                           class="form-control"
                           name="nom"
                           id="nom"
                           value="${immeuble.nom}"
                           placeholder="Ex: Résidence Les Jardins"
                           required/>
                </div>

                <div class="form-group">
                    <label for="adresse">Adresse complète <span class="required">*</span></label>
                    <input type="text"
                           class="form-control"
                           name="adresse"
                           id="adresse"
                           value="${immeuble.adresse}"
                           placeholder="Ex: 123 Rue de la Paix, 75001 Paris"
                           required/>
                </div>

                <div class="form-group">
                    <label for="description">Description <span class="required">*</span></label>
                    <textarea class="form-control"
                              name="description"
                              id="description"
                              placeholder="Décrivez votre immeuble (architecture, environnement, points forts...)"
                              required>${immeuble.description}</textarea>
                </div>
            </div>

            <!-- Propriétaire -->
            <div class="form-section">
                <h3 class="form-section-title">Propriétaire</h3>

                <div class="form-group">
                    <label for="proprietaire">Propriétaire <span class="required">*</span></label>
                    <select class="form-control" name="proprietaireId" id="proprietaire" required>
                        <option value="">-- Sélectionner un propriétaire --</option>
                        <c:forEach items="${proprietaires}" var="p">
                            <option value="${p.id}"
                                    <c:if test="${not empty immeuble && immeuble.proprietaire.id == p.id}">selected</c:if>>
                                    ${p.nomComplet} (${p.email})
                            </option>
                        </c:forEach>
                    </select>
                </div>
            </div>

            <!-- Équipements -->
            <div class="form-section">
                <h3 class="form-section-title">Équipements disponibles</h3>

                <div class="checkbox-group">
                    <c:set var="equipement" value="${immeuble.equipements}" />

                    <div class="checkbox-item">
                        <input type="checkbox"
                               name="equipements"
                               value="Ascenseur"
                               id="ascenseur"
                               <c:if test="${equipement != null && equipement.contains('Ascenseur')}">checked</c:if>>
                        <label for="ascenseur">Ascenseur</label>
                    </div>

                    <div class="checkbox-item">
                        <input type="checkbox"
                               name="equipements"
                               value="Parking"
                               id="parking"
                               <c:if test="${equipement != null && equipement.contains('Parking')}">checked</c:if>>
                        <label for="parking">Parking</label>
                    </div>

                    <div class="checkbox-item">
                        <input type="checkbox"
                               name="equipements"
                               value="Piscine"
                               id="piscine"
                               <c:if test="${equipement != null && equipement.contains('Piscine')}">checked</c:if>>
                        <label for="piscine">Piscine</label>
                    </div>

                    <div class="checkbox-item">
                        <input type="checkbox"
                               name="equipements"
                               value="Sécurité 24/7"
                               id="securite"
                               <c:if test="${equipement != null && equipement.contains('Sécurité 24/7')}">checked</c:if>>
                        <label for="securite">Sécurité 24/7</label>
                    </div>

                    <div class="checkbox-item">
                        <input type="checkbox"
                               name="equipements"
                               value="Salle de sport"
                               id="sport"
                               <c:if test="${equipement != null && equipement.contains('Salle de sport')}">checked</c:if>>
                        <label for="sport">Salle de sport</label>
                    </div>
                </div>
            </div>

            <!-- Actions -->
            <div class="form-actions">
                <button type="submit" class="btn btn-primary">
                    <c:if test="${not empty immeuble}">Mettre à jour</c:if>
                    <c:if test="${empty immeuble}">Enregistrer</c:if>
                </button>
                <a href="immeuble?action=list" class="btn btn-secondary">
                    Annuler
                </a>
            </div>
        </form>
    </div>
</div>

</body>
</html>