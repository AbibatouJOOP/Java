<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page session="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Tableau de bord - Locataire</title>
    <style>
        body {
            margin: 0;
            padding: 20px;
            font-family: 'Segoe UI', sans-serif;
            background: white;
            min-height: 100vh;
            color: #2c3e50;
        }

        .header {
            text-align: center;
            margin-bottom: 30px;
            color: white;
        }

        h1 {
            margin-bottom: 10px;
            font-size: 2.2rem;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }

        .subtitle {
            margin-bottom: 30px;
            color: rgba(255,255,255,0.9);
            font-size: 1.1rem;
            font-weight: 300;
        }

        .dashboard {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 25px;
            max-width: 1000px;
            margin: 0 auto;
        }

        .card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
            border: 1px solid rgba(255,255,255,0.3);
            position: relative;
            overflow: hidden;
        }

        .card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #74b9ff 0%, #0984e3 100%);
        }

        .card:hover {
            transform: translateY(-8px);
            box-shadow: 0 25px 45px rgba(0,0,0,0.2);
        }

        .card.expenses::before { background: linear-gradient(135deg, #fd79a8 0%, #e84393 100%); }
        .card.locations::before { background: linear-gradient(135deg, #00b894 0%, #00cec9 100%); }
        .card.demandes::before { background: linear-gradient(135deg, #fdcb6e 0%, #e17055 100%); }

        .card h2 {
            font-size: 2.5rem;
            margin: 10px 0;
            color: #74b9ff;
            font-weight: 700;
        }

        .card.expenses h2 { color: #fd79a8; }
        .card.locations h2 { color: #00b894; }
        .card.demandes h2 { color: #fdcb6e; }

        .card p {
            font-size: 1.1rem;
            color: #555;
            margin: 5px 0;
            font-weight: 500;
        }

        .highlight {
            font-weight: 700;
            color: #2c3e50;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .expenses-card {
            grid-column: span 2;
            text-align: center;
            background: linear-gradient(135deg, #fd79a8 0%, #e84393 100%);
            color: white;
            border: none;
        }

        .expenses-card::before {
            display: none;
        }

        .expenses-card h2 {
            color: white;
            font-size: 3rem;
        }

        .expenses-card p {
            color: rgba(255,255,255,0.9);
            font-size: 1.2rem;
        }

        .stats-section {
            margin-top: 40px;
        }

        .section-title {
            text-align: center;
            font-size: 1.5rem;
            color: white;
            margin-bottom: 25px;
            font-weight: 600;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            max-width: 600px;
            margin: 0 auto;
        }

        .mini-card {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px);
            padding: 20px;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
            text-align: center;
            transition: transform 0.2s ease;
        }

        .mini-card:hover {
            transform: translateY(-3px);
        }

        .mini-card h3 {
            font-size: 1.8rem;
            margin: 10px 0;
            color: #74b9ff;
        }

        .mini-card p {
            color: #666;
            font-size: 0.9rem;
            margin: 0;
        }

        @media (max-width: 768px) {
            .dashboard {
                grid-template-columns: 1fr;
                gap: 20px;
            }

            .expenses-card {
                grid-column: span 1;
            }

            h1 { font-size: 1.8rem; }
            .card h2 { font-size: 2rem; }
        }
    </style>
</head>
<body>
<div class="header">
    <h1>Tableau de bord - Locataire</h1>
    <p class="subtitle">Bienvenue, ${sessionScope.user.nomComplet} ! Suivez vos locations et trouvez votre prochaine habitation.</p>
</div>

<!-- Mes activités -->
<div class="dashboard">
    <div class="card locations">
        <h2>${locationCount}</h2>
        <p>Mes <span class="highlight">locations</span></p>
    </div>

    <div class="card">
        <h2>${paiementCount}</h2>
        <p>Paiements <span class="highlight">effectués</span></p>
    </div>

    <div class="card demandes">
        <h2>${demandeCount}</h2>
        <p>Mes <span class="highlight">demandes</span></p>
    </div>
</div>

<!-- Mes dépenses -->
<div class="stats-section">
    <div class="dashboard">
        <div class="card expenses-card">
            <h2><fmt:formatNumber value="${montantPaye}" type="currency" currencySymbol="FCFA" /></h2>
            <p>Total de mes <span class="highlight">paiements</span></p>
        </div>
    </div>
</div>

<!-- Opportunités -->
<div class="stats-section">
    <h3 class="section-title">Opportunités de logement</h3>
    <div class="stats-grid">
        <div class="mini-card">
            <h3>${unitesDisponibles}</h3>
            <p>Unités disponibles</p>
        </div>

        <div class="mini-card">
            <h3>${immeubleCount}</h3>
            <p>Immeubles sur la plateforme</p>
        </div>
    </div>
</div>
</body>
</html>