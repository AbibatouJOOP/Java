<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page session="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Tableau de bord - Administrateur</title>
    <style>
        body {
            margin: 0;
            padding: 20px;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
        }

        .header {
            text-align: center;
            margin-bottom: 30px;
        }

        h1 {
            margin-bottom: 10px;
            color: #2c3e50;
            font-size: 2.2rem;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.1);
        }

        .subtitle {
            margin-bottom: 30px;
            color: #555;
            font-size: 1.1rem;
            font-weight: 300;
        }

        .dashboard {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 25px;
            max-width: 1400px;
            margin: 0 auto;
        }

        .card {
            background: linear-gradient(145deg, #ffffff 0%, #f8f9fa 100%);
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
            border: 1px solid rgba(255,255,255,0.2);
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
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        .card:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.15);
        }

        .card.revenue::before { background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%); }
        .card.locations::before { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
        .card.demandes::before { background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%); }

        .card h2 {
            font-size: 2.5rem;
            margin: 10px 0;
            color: #667eea;
            font-weight: 700;
            text-shadow: 1px 1px 2px rgba(0,0,0,0.1);
        }

        .card.revenue h2 { color: #11998e; }
        .card.locations h2 { color: #5a67d8; }
        .card.demandes h2 { color: #ed64a6; }

        .card p {
            font-size: 1.1rem;
            color: #666;
            margin: 5px 0;
            font-weight: 500;
        }

        .highlight {
            font-weight: 700;
            color: #2c3e50;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .stats-section {
            margin-top: 40px;
        }

        .section-title {
            text-align: center;
            font-size: 1.5rem;
            color: #2c3e50;
            margin-bottom: 25px;
            font-weight: 600;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            max-width: 1000px;
            margin: 0 auto;
        }

        .mini-card {
            background: white;
            padding: 20px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
            text-align: center;
            transition: transform 0.2s ease;
        }

        .mini-card:hover {
            transform: translateY(-3px);
        }

        .mini-card h3 {
            font-size: 1.8rem;
            margin: 10px 0;
            color: #667eea;
        }

        .mini-card p {
            color: #666;
            font-size: 0.9rem;
            margin: 0;
        }

        .revenue-card {
            grid-column: span 2;
            text-align: center;
            background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);
            color: white;
        }

        .revenue-card h2 {
            color: white;
            font-size: 3rem;
        }

        .revenue-card p {
            color: rgba(255,255,255,0.9);
            font-size: 1.2rem;
        }

        @media (max-width: 768px) {
            .dashboard {
                grid-template-columns: 1fr;
                gap: 20px;
            }

            .revenue-card {
                grid-column: span 1;
            }

            h1 { font-size: 1.8rem; }
            .card h2 { font-size: 2rem; }
        }
    </style>
</head>
<body>
<div class="header">
    <h1>Tableau de bord - Administrateur</h1>
    <p class="subtitle">Bienvenue, ${sessionScope.user.nomComplet} ! Voici un aperçu complet de la plateforme.</p>
</div>

<!-- Statistiques principales -->
<div class="dashboard">
    <div class="card">
        <h2>${immeubleCount}</h2>
        <p>Immeubles <span class="highlight">enregistrés</span></p>
    </div>

    <div class="card">
        <h2>${uniteCount}</h2>
        <p>Unités de <span class="highlight">location</span></p>
    </div>

    <div class="card">
        <h2>${utilisateurCount}</h2>
        <p>Utilisateurs <span class="highlight">inscrits</span></p>
    </div>

    <div class="card">
        <h2>${locataireCount}</h2>
        <p>Locataires <span class="highlight">actifs</span></p>
    </div>

    <div class="card locations">
        <h2>${locationCount}</h2>
        <p>Contrats de <span class="highlight">location</span></p>
    </div>

    <div class="card revenue">
        <h2>${paiementCount}</h2>
        <p>Paiements <span class="highlight">enregistrés</span></p>
    </div>
</div>

<!-- Revenus totaux -->
<div class="stats-section">
    <div class="dashboard">
        <div class="card revenue-card">
            <h2><fmt:formatNumber value="${revenuTotal}" type="currency" currencySymbol="FCFA" /></h2>
            <p>Chiffre d'affaires <span class="highlight">total</span> généré</p>
        </div>
    </div>
</div>

<!-- Statistiques détaillées -->
<div class="stats-section">
    <h3 class="section-title">Statistiques détaillées</h3>
    <div class="stats-grid">
        <div class="mini-card">
            <h3>${locationsActives}</h3>
            <p>Locations actives</p>
        </div>

        <div class="mini-card">
            <h3>${locationsExpirees}</h3>
            <p>Locations expirées</p>
        </div>

        <div class="mini-card">
            <h3>${demandesPendantes}</h3>
            <p>Demandes en attente</p>
        </div>

        <div class="mini-card">
            <h3>${demandesAcceptees}</h3>
            <p>Demandes acceptées</p>
        </div>

        <div class="mini-card">
            <h3>${demandesRejetees}</h3>
            <p>Demandes rejetées</p>
        </div>
    </div>
</div>
</body>
</html>