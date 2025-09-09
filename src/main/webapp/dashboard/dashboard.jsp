<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page session="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:if test="${sessionScope.user == null}">
    Vous n’êtes pas connecté.
</c:if>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard Admin | PropertyManager</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            color: #2c3e50;
        }

        /* Enhanced Navbar */
        .navbar {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.2);
            padding: 0;
            box-shadow: 0 4px 30px rgba(0, 0, 0, 0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .navbar-container {
            max-width: 1400px;
            margin: 0 auto;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 20px;
        }

        /* Logo/Brand */
        .navbar-brand {
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 1.5rem;
            font-weight: 700;
            color: #2c3e50;
            text-decoration: none;
            padding: 15px 0;
        }

        .navbar-brand::before {
            content: "🏢";
            font-size: 2rem;
        }

        .navbar-brand:hover {
            color: #667eea;
            text-decoration: none;
        }

        /* Navigation Menu */
        .navbar-nav {
            display: flex;
            align-items: center;
            list-style: none;
            gap: 5px;
            flex-wrap: wrap;
        }

        .nav-item {
            position: relative;
        }

        .nav-link {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 12px 20px;
            color: #2c3e50;
            text-decoration: none;
            font-weight: 500;
            font-size: 0.95rem;
            border-radius: 12px;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .nav-link::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            transition: left 0.3s ease;
            z-index: -1;
        }

        .nav-link:hover::before {
            left: 0;
        }

        .nav-link:hover {
            color: white;
            text-decoration: none;
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
        }

        /* User section */
        .navbar-user {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 8px 16px;
            background: rgba(102, 126, 234, 0.1);
            border-radius: 12px;
            border: 1px solid rgba(102, 126, 234, 0.2);
        }

        .user-avatar {
            width: 35px;
            height: 35px;
            border-radius: 50%;
            background: linear-gradient(135deg, #667eea, #764ba2);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
            font-size: 0.9rem;
        }

        .user-details {
            display: flex;
            flex-direction: column;
        }

        .user-name {
            font-weight: 600;
            font-size: 0.9rem;
            color: #2c3e50;
        }

        .user-role {
            font-size: 0.75rem;
            color: #667eea;
            font-weight: 500;
        }

        /* Logout button */
        .logout-btn {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 10px 20px;
            background: linear-gradient(135deg, #ff7675, #d63031);
            color: white;
            text-decoration: none;
            border-radius: 12px;
            font-weight: 500;
            transition: all 0.3s ease;
            box-shadow: 0 2px 10px rgba(214, 48, 49, 0.3);
        }

        .logout-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 20px rgba(214, 48, 49, 0.4);
            color: white;
            text-decoration: none;
        }

        .logout-btn::before {
            content: "🚪";
            font-size: 1.1rem;
        }

        /* Content area */
        .content-container {
            position: relative;
            background: #f5f7fa;
            min-height: calc(100vh - 70px);
        }

        .content-frame {
            width: 100%;
            height: calc(100vh - 70px);
            border: none;
            background: #f5f7fa;
        }

        /* Mobile hamburger menu */
        .mobile-menu-toggle {
            display: none;
            flex-direction: column;
            cursor: pointer;
            padding: 5px;
            gap: 3px;
        }

        .hamburger-line {
            width: 25px;
            height: 3px;
            background: #2c3e50;
            border-radius: 2px;
            transition: all 0.3s ease;
        }

        /* Mobile responsive */
        @media (max-width: 1024px) {
            .navbar-nav {
                gap: 2px;
            }

            .nav-link {
                padding: 10px 15px;
                font-size: 0.9rem;
            }

            .user-details {
                display: none;
            }
        }

        @media (max-width: 768px) {
            .navbar-container {
                padding: 0 15px;
            }

            .navbar-nav {
                position: absolute;
                top: 100%;
                left: 0;
                right: 0;
                background: rgba(255, 255, 255, 0.98);
                backdrop-filter: blur(10px);
                flex-direction: column;
                padding: 20px;
                gap: 10px;
                box-shadow: 0 8px 30px rgba(0, 0, 0, 0.1);
                transform: translateY(-20px);
                opacity: 0;
                visibility: hidden;
                transition: all 0.3s ease;
            }

            .navbar-nav.active {
                transform: translateY(0);
                opacity: 1;
                visibility: visible;
            }

            .nav-link {
                width: 100%;
                justify-content: flex-start;
                padding: 15px 20px;
            }

            .mobile-menu-toggle {
                display: flex;
            }

            .mobile-menu-toggle.active .hamburger-line:nth-child(1) {
                transform: rotate(45deg) translate(6px, 6px);
            }

            .mobile-menu-toggle.active .hamburger-line:nth-child(2) {
                opacity: 0;
            }

            .mobile-menu-toggle.active .hamburger-line:nth-child(3) {
                transform: rotate(-45deg) translate(6px, -6px);
            }

            .navbar-user {
                gap: 10px;
            }

            .logout-btn {
                padding: 8px 15px;
                font-size: 0.9rem;
            }
        }

        /* Navigation icons */
        .nav-link[href*="acceuilAdmin"]::before { content: "🏠"; font-size: 1.1rem; }
        .nav-link[href*="unite"]::before { content: "🏠"; font-size: 1.1rem; }
        .nav-link[href*="locataire"]::before { content: "👤"; font-size: 1.1rem; }
        .nav-link[href*="immeuble"]::before { content: "🏢"; font-size: 1.1rem; }
        .nav-link[href*="location"]::before { content: "📋"; font-size: 1.1rem; }
        .nav-link[href*="utilisateur"]::before { content: "👥"; font-size: 1.1rem; }
        .nav-link[href*="paiement"]::before { content: "💰"; font-size: 1.1rem; }

        /* Loading animation */
        .loading-overlay {
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(255, 255, 255, 0.8);
            display: flex;
            align-items: center;
            justify-content: center;
            opacity: 0;
            visibility: hidden;
            transition: all 0.3s ease;
            z-index: 100;
        }

        .loading-overlay.show {
            opacity: 1;
            visibility: visible;
        }

        .spinner {
            width: 40px;
            height: 40px;
            border: 4px solid #e0e6ed;
            border-left-color: #667eea;
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        /* Active nav link */
        .nav-link.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .nav-link.active::before {
            left: 0;
        }

        /* Animations */
        .navbar {
            animation: slideDown 0.5s ease-out;
        }

        @keyframes slideDown {
            from {
                transform: translateY(-100%);
                opacity: 0;
            }
            to {
                transform: translateY(0);
                opacity: 1;
            }
        }

        /* Hover effects for better UX */
        .user-info:hover {
            background: rgba(102, 126, 234, 0.15);
            transform: translateY(-1px);
            transition: all 0.3s ease;
        }
    </style>
</head>
<body>
<!-- Enhanced Navbar -->
<nav class="navbar">
    <div class="navbar-container">
        <!-- Brand/Logo -->
        <a href="#" class="navbar-brand" onclick="loadHome()">
            PropertyManager
        </a>

        <!-- Navigation Links -->
        <ul class="navbar-nav" id="navMenu">
            <!-- ADMIN -->
            <c:if test="${sessionScope.user.role == 'ADMIN'}">
                <a href="#" class="nav-link active" onclick="loadPage('../dashboard', this)">
                    Tableau de bord
                </a>
                <li class="nav-item"><a href="#" class="nav-link" onclick="loadPage('../utilisateur?action=list', this)">Utilisateurs</a></li>
                <li class="nav-item"><a href="#" class="nav-link" onclick="loadPage('../immeuble?action=list', this)">Immeubles</a></li>
                <li class="nav-item"><a href="#" class="nav-link" onclick="loadPage('../unite?action=list', this)">Unités</a></li>
                <li class="nav-item"><a href="#" class="nav-link" onclick="loadPage('../demande?action=list', this)">Demandes</a></li>
                <li class="nav-item"><a href="#" class="nav-link" onclick="loadPage('../locataire?action=list', this)">Locataires</a></li>
                <li class="nav-item"><a href="#" class="nav-link" onclick="loadPage('../location?action=list', this)">Locations</a></li>
                <li class="nav-item"><a href="#" class="nav-link" onclick="loadPage('../paiement?action=list', this)">Paiements</a></li>
            </c:if>

            <!-- PROPRIETAIRE -->
            <c:if test="${sessionScope.user.role == 'PROPRIETAIRE'}">
                <a href="#" class="nav-link active" onclick="loadPage('../dashboard', this)">
                    Tableau de bord
                </a>
                <li class="nav-item"><a href="#" class="nav-link" onclick="loadPage('../immeuble?action=list', this)">Mes Immeubles</a></li>
                <li class="nav-item"><a href="#" class="nav-link" onclick="loadPage('../unite?action=list', this)">Mes Unités</a></li>
                <li class="nav-item"><a href="#" class="nav-link" onclick="loadPage('../demande?action=list', this)">Demandes</a></li>
                <li class="nav-item"><a href="#" class="nav-link" onclick="loadPage('../location?action=list', this)">Locations</a></li>
                <li class="nav-item"><a href="#" class="nav-link" onclick="loadPage('../paiement?action=list', this)">Paiements</a></li>
            </c:if>

            <!-- LOCATAIRE -->
            <c:if test="${sessionScope.user.role == 'LOCATAIRE'}">
                <a href="#" class="nav-link active" onclick="loadPage('../dashboard', this)">
                    Tableau de bord
                </a>
                <li class="nav-item"><a href="#" class="nav-link" onclick="loadPage('../unite?action=list', this)">Unités</a></li>
                <li class="nav-item"><a href="#" class="nav-link" onclick="loadPage('../demande?action=list', this)">Mes Demandes</a></li>
                <li class="nav-item"><a href="#" class="nav-link" onclick="loadPage('../location?action=list', this)">Mes Locations</a></li>
                <li class="nav-item"><a href="#" class="nav-link" onclick="loadPage('../paiement?action=list', this)">Mes Paiements</a></li>
            </c:if>
        </ul>


        <!-- User Section -->
        <div class="navbar-user">
            <!-- User Info -->
            <div class="user-info">
                <div class="user-avatar">
                    ${sessionScope.user.nomComplet.substring(0,1).toUpperCase()}
                </div>
                <div class="user-details">
                    <div class="user-name">${sessionScope.user.nomComplet}</div>
                    <c:if test="${sessionScope.user.role == 'ADMIN'}">
                        <div class="user-role">Administrateur</div>
                    </c:if>
                    <c:if test="${sessionScope.user.role == 'PROPRIETAIRE'}">
                        <div class="user-role">Proprietaire</div>
                    </c:if>
                    <c:if test="${sessionScope.user.role == 'LOCATAIRE'}">
                        <div class="user-role">Locataire</div>
                    </c:if>

                </div>
            </div>

            <!-- Logout Button -->
            <a href="../logout" class="logout-btn" target="_top">
                Déconnexion
            </a>

            <!-- Mobile Menu Toggle -->
            <div class="mobile-menu-toggle" id="mobileToggle">
                <div class="hamburger-line"></div>
                <div class="hamburger-line"></div>
                <div class="hamburger-line"></div>
            </div>
        </div>
    </div>
</nav>

<!-- Content Container -->
<div class="content-container">
    <!-- Loading Overlay -->
    <div class="loading-overlay" id="loadingOverlay">
        <div class="spinner"></div>
    </div>

    <!-- Content Frame -->
    <iframe name="contentFrame" class="content-frame" src="../dashboard" onload="hideLoading()"></iframe>
</div>

<script>
    // Mobile menu toggle
    document.getElementById('mobileToggle').addEventListener('click', function() {
        const navMenu = document.getElementById('navMenu');
        const toggle = document.getElementById('mobileToggle');

        navMenu.classList.toggle('active');
        toggle.classList.toggle('active');
    });

    // Close mobile menu when clicking outside
    document.addEventListener('click', function(e) {
        const navMenu = document.getElementById('navMenu');
        const toggle = document.getElementById('mobileToggle');
        const navbar = document.querySelector('.navbar');

        if (!navbar.contains(e.target)) {
            navMenu.classList.remove('active');
            toggle.classList.remove('active');
        }
    });

    // Loading functions
    function showLoading() {
        document.getElementById('loadingOverlay').classList.add('show');
    }

    function hideLoading() {
        document.getElementById('loadingOverlay').classList.remove('show');
    }

    // Load page function with active state management
    function loadPage(url, linkElement) {
        // Remove active class from all links
        document.querySelectorAll('.nav-link').forEach(link => {
            link.classList.remove('active');
        });

        // Add active class to clicked link
        linkElement.classList.add('active');

        // Show loading
        showLoading();

        // Load page in iframe
        document.querySelector('.content-frame').src = url;

        // Close mobile menu
        document.getElementById('navMenu').classList.remove('active');
        document.getElementById('mobileToggle').classList.remove('active');
    }

    // Load home function
    function loadHome() {
        const homeLink = document.querySelector('.nav-link[onclick*="acceuilAdmin"]');
        if (homeLink) {
            loadPage('../dashboard', homeLink);
        }
    }

    // Initialize page
    document.addEventListener('DOMContentLoaded', function() {
        // Set initial loading state
        hideLoading();

        // Add click listeners for responsive behavior
        window.addEventListener('resize', function() {
            if (window.innerWidth > 768) {
                document.getElementById('navMenu').classList.remove('active');
                document.getElementById('mobileToggle').classList.remove('active');
            }
        });
    });

    // Handle iframe loading
    document.querySelector('.content-frame').addEventListener('load', function() {
        hideLoading();
    });
</script>
</body>
</html>