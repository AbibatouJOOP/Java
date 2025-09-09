<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>
        <c:if test="${not empty utilisateur}">Modifier un utilisateur</c:if>
        <c:if test="${empty utilisateur}">Ajouter un utilisateur</c:if>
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
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .container {
            max-width: 600px;
            width: 100%;
        }

        .form-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.15);
            border: 1px solid rgba(255, 255, 255, 0.2);
            animation: slideUp 0.6s ease-out;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .form-header {
            text-align: center;
            margin-bottom: 40px;
        }

        .form-header h1 {
            font-size: 2.2rem;
            font-weight: 300;
            color: #2c3e50;
            margin-bottom: 10px;
        }

        .form-header p {
            color: #7f8c8d;
            font-size: 1.1rem;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #2c3e50;
            font-weight: 600;
            font-size: 0.95rem;
            letter-spacing: 0.3px;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 15px 20px;
            border: 2px solid #e0e6ed;
            border-radius: 12px;
            font-size: 1rem;
            font-family: inherit;
            background: #fff;
            transition: all 0.3s ease;
            color: #2c3e50;
        }

        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: #6c5ce7;
            box-shadow: 0 0 0 3px rgba(108, 92, 231, 0.1);
            transform: translateY(-2px);
        }

        .form-group input:hover,
        .form-group select:hover {
            border-color: #a29bfe;
        }

        /* Select styling */
        select {
            cursor: pointer;
            appearance: none;
            background-image: url('data:image/svg+xml;utf8,<svg fill="%23666" height="24" viewBox="0 0 24 24" width="24" xmlns="http://www.w3.org/2000/svg"><path d="M7 10l5 5 5-5z"/></svg>');
            background-repeat: no-repeat;
            background-position: right 15px center;
            background-size: 20px;
        }

        /* Buttons */
        .form-actions {
            display: flex;
            gap: 15px;
            margin-top: 35px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 15px 30px;
            border: none;
            border-radius: 12px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            transition: all 0.3s ease;
            flex: 1;
            min-width: 140px;
        }

        .btn-primary {
            background: linear-gradient(135deg, #6c5ce7 0%, #a29bfe 100%);
            color: white;
            box-shadow: 0 4px 15px rgba(108, 92, 231, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(108, 92, 231, 0.4);
            color: white;
            text-decoration: none;
        }

        .btn-secondary {
            background: linear-gradient(135deg, #636e72 0%, #2d3436 100%);
            color: white;
            box-shadow: 0 4px 15px rgba(99, 110, 114, 0.3);
        }

        .btn-secondary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(99, 110, 114, 0.4);
            color: white;
            text-decoration: none;
        }

        /* Alert messages */
        .alert {
            padding: 15px 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            border-left: 4px solid;
            font-weight: 500;
            animation: slideDown 0.4s ease-out;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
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

        /* Responsive */
        @media (max-width: 768px) {
            .form-card {
                padding: 30px 25px;
                margin: 10px;
            }

            .form-header h1 {
                font-size: 1.8rem;
            }

            .form-actions {
                flex-direction: column;
            }

            .btn {
                min-width: 100%;
            }
        }

        @media (max-width: 480px) {
            body {
                padding: 10px;
            }

            .form-card {
                padding: 25px 20px;
            }

            .form-header h1 {
                font-size: 1.6rem;
            }
        }

        /* Back to list link styling */
        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            color: #6c5ce7;
            text-decoration: none;
            margin-bottom: 20px;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .back-link:hover {
            color: #a29bfe;
            text-decoration: none;
            transform: translateX(-5px);
        }
    </style>
</head>
<body>
<div class="container">
    <a href="utilisateur?action=list" class="back-link">
        ← Retour à la liste des utilisateurs
    </a>

    <div class="form-card">
        <div class="form-header">
            <h1>
                <c:if test="${not empty utilisateur}">Modifier utilisateur</c:if>
                <c:if test="${empty utilisateur}">Nouvel utilisateur</c:if>
            </h1>
            <p>
                <c:if test="${not empty utilisateur}">Modifiez les informations de l'utilisateur</c:if>
                <c:if test="${empty utilisateur}">Créez un nouveau compte utilisateur</c:if>
            </p>
        </div>

        <!-- Messages d'alerte -->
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

        <form action="utilisateur?action=${not empty utilisateur ? 'update' : 'save'}" method="post">
            <c:if test="${not empty utilisateur}">
                <input type="hidden" name="id" value="${utilisateur.id}"/>
            </c:if>

            <div class="form-group">
                <label for="nomComplet">Nom complet *</label>
                <input type="text"
                       name="nomComplet"
                       id="nomComplet"
                       value="${utilisateur.nomComplet}"
                       required
                       placeholder="Entrez le nom complet"
                       minlength="2"
                       maxlength="100"/>
            </div>

            <div class="form-group">
                <label for="email">Adresse email *</label>
                <input type="email"
                       name="email"
                       id="email"
                       value="${utilisateur.email}"
                       required
                       placeholder="exemple@email.com"/>
            </div>

            <c:if test="${empty utilisateur}">
                <div class="form-group">
                    <label for="password">Mot de passe *</label>
                    <input type="password"
                           name="password"
                           id="password"
                           required
                           placeholder="Créez un mot de passe sécurisé"
                           minlength="6"/>
                </div>
            </c:if>

            <div class="form-group">
                <label for="role">Rôle utilisateur *</label>
                <select name="role" id="role" required>
                    <option value="">-- Sélectionnez un rôle --</option>
                    <option value="ADMIN" <c:if test="${utilisateur.role == 'ADMIN'}">selected</c:if>>
                        Administrateur
                    </option>
                    <option value="PROPRIETAIRE" <c:if test="${utilisateur.role == 'PROPRIETAIRE'}">selected</c:if>>
                        Propriétaire
                    </option>
                    <option value="LOCATAIRE" <c:if test="${utilisateur.role == 'LOCATAIRE'}">selected</c:if>>
                        Locataire
                    </option>
                </select>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primary">
                    <c:if test="${not empty utilisateur}">Mettre à jour</c:if>
                    <c:if test="${empty utilisateur}">Créer le compte</c:if>
                </button>
                <a href="utilisateur?action=list" class="btn btn-secondary">
                    Annuler
                </a>
            </div>
        </form>
    </div>
</div>
</body>
</html>