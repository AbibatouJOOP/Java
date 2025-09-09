<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inscription - GestLocation</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: white;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem 1rem;
        }

        .auth-container {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            padding: 3rem;
            width: 100%;
            max-width: 500px;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .brand {
            text-align: center;
            margin-bottom: 2rem;
        }

        .brand-icon {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            border-radius: 15px;
            margin: 0 auto 1rem;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.5rem;
        }

        .brand h1 {
            color: #2c3e50;
            font-size: 1.8rem;
            margin-bottom: 0.5rem;
        }

        .brand p {
            color: #7f8c8d;
            font-size: 0.9rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            color: #2c3e50;
            font-weight: 500;
        }

        .input-wrapper {
            position: relative;
        }

        .input-wrapper i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #7f8c8d;
            z-index: 1;
        }

        .form-control {
            width: 100%;
            padding: 15px 15px 15px 45px;
            border: 2px solid #e9ecef;
            border-radius: 12px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: #f8f9fa;
        }

        .form-control:focus {
            outline: none;
            border-color: #667eea;
            background: white;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        .select-wrapper {
            position: relative;
        }

        .select-wrapper select {
            appearance: none;
            width: 100%;
            padding: 15px 45px 15px 45px;
            border: 2px solid #e9ecef;
            border-radius: 12px;
            font-size: 1rem;
            background: #f8f9fa;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .select-wrapper::after {
            content: '\f107';
            font-family: 'Font Awesome 6 Free';
            font-weight: 900;
            position: absolute;
            right: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #7f8c8d;
            pointer-events: none;
        }

        .select-wrapper select:focus {
            outline: none;
            border-color: #667eea;
            background: white;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        .role-cards {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
            margin-top: 0.5rem;
        }

        .role-card {
            padding: 1rem;
            border: 2px solid #e9ecef;
            border-radius: 12px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            background: #f8f9fa;
        }

        .role-card:hover {
            border-color: #667eea;
            background: white;
        }

        .role-card.selected {
            border-color: #667eea;
            background: rgba(102, 126, 234, 0.1);
        }

        .role-card i {
            font-size: 1.5rem;
            color: #667eea;
            margin-bottom: 0.5rem;
        }

        .role-card h4 {
            color: #2c3e50;
            margin-bottom: 0.3rem;
        }

        .role-card p {
            font-size: 0.85rem;
            color: #7f8c8d;
        }

        .role-card input[type="radio"] {
            display: none;
        }

        .btn-primary {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 1rem;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
        }

        .divider {
            text-align: center;
            margin: 2rem 0;
            position: relative;
        }

        .divider::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 0;
            right: 0;
            height: 1px;
            background: #e9ecef;
        }

        .divider span {
            background: rgba(255, 255, 255, 0.95);
            padding: 0 1rem;
            color: #7f8c8d;
            font-size: 0.9rem;
        }

        .auth-link {
            text-align: center;
        }

        .auth-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s ease;
        }

        .auth-link a:hover {
            color: #764ba2;
        }

        .alert {
            padding: 15px;
            border-radius: 12px;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
        }

        .alert-error {
            background: #f8d7da;
            border-left: 4px solid #dc3545;
            color: #721c24;
        }

        .alert i {
            margin-right: 10px;
            font-size: 1.1rem;
        }

        @media (max-width: 480px) {
            .auth-container {
                padding: 2rem 1.5rem;
            }

            .role-cards {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
<div class="auth-container">
    <div class="brand">
        <div class="brand-icon">
            <i class="fas fa-building"></i>
        </div>
        <h1>GestLocation</h1>
        <p>Créer votre compte</p>
    </div>

    <c:if test="${param.error != null}">
        <div class="alert alert-error">
            <i class="fas fa-exclamation-circle"></i>
            <span>Erreur : ${param.error}</span>
        </div>
    </c:if>

    <form method="post" action="register">
        <div class="form-group">
            <label for="nomComplet">Nom complet</label>
            <div class="input-wrapper">
                <i class="fas fa-user"></i>
                <input type="text" id="nomComplet" name="nomComplet" class="form-control"
                       placeholder="Votre nom complet" required>
            </div>
        </div>

        <div class="form-group">
            <label for="email">Adresse email</label>
            <div class="input-wrapper">
                <i class="fas fa-envelope"></i>
                <input type="email" id="email" name="email" class="form-control"
                       placeholder="votre@email.com" required>
            </div>
        </div>

        <div class="form-group">
            <label for="password">Mot de passe</label>
            <div class="input-wrapper">
                <i class="fas fa-lock"></i>
                <input type="password" id="password" name="password" class="form-control"
                       placeholder="••••••••" required minlength="6">
            </div>
        </div>

        <div class="form-group">
            <label>Type de compte</label>
            <div class="role-cards">
                <label class="role-card" for="locataire">
                    <input type="radio" id="locataire" name="role" value="LOCATAIRE" required>
                    <i class="fas fa-home"></i>
                    <h4>Locataire</h4>
                    <p>Rechercher et louer des logements</p>
                </label>
                <label class="role-card" for="proprietaire">
                    <input type="radio" id="proprietaire" name="role" value="PROPRIETAIRE" required>
                    <i class="fas fa-building"></i>
                    <h4>Propriétaire</h4>
                    <p>Gérer vos biens immobiliers</p>
                </label>
            </div>
        </div>

        <button type="submit" class="btn-primary">
            <i class="fas fa-user-plus"></i> Créer mon compte
        </button>
    </form>

    <div class="divider">
        <span>Déjà inscrit ?</span>
    </div>

    <div class="auth-link">
        <p><a href="login"><i class="fas fa-sign-in-alt"></i> Se connecter</a></p>
    </div>
</div>

<script>
    // Gestion de la sélection des rôles
    document.querySelectorAll('.role-card').forEach(card => {
        card.addEventListener('click', function() {
            // Retirer la classe selected de toutes les cartes
            document.querySelectorAll('.role-card').forEach(c => c.classList.remove('selected'));
            // Ajouter la classe selected à la carte cliquée
            this.classList.add('selected');
            // Cocher le radio button correspondant
            this.querySelector('input[type="radio"]').checked = true;
        });
    });
</script>
</body>
</html>