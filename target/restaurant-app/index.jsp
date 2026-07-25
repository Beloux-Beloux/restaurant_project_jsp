<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Restaurant — Tableau de bord</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
</head>
<body>
    <!-- Sidebar -->
    <aside class="sidebar">
        <div class="sidebar-header">
            <a href="${pageContext.request.contextPath}/" class="logo">
                <div class="logo-icon">R</div>
                <div>
                    <h2>Restaurant</h2>
                    <small>Système de gestion</small>
                </div>
            </a>
        </div>
        <nav class="sidebar-nav">
            <div class="nav-label">Navigation</div>
            <a href="${pageContext.request.contextPath}/" class="active">
                <span class="nav-icon">🏠</span> Tableau de bord
            </a>
            <a href="${pageContext.request.contextPath}/tables">
                <span class="nav-icon">🪑</span> Tables
            </a>
            <a href="${pageContext.request.contextPath}/menu">
                <span class="nav-icon">📋</span> Menu
            </a>
            <a href="${pageContext.request.contextPath}/commandes">
                <span class="nav-icon">🧾</span> Commandes
            </a>
            <a href="${pageContext.request.contextPath}/reservations">
                <span class="nav-icon">📅</span> Réservations
            </a>
            <a href="${pageContext.request.contextPath}/rapport">
                <span class="nav-icon">📊</span> Rapport
            </a>
        </nav>
        <div class="sidebar-footer">
            &copy; 2026 Restaurant Management System
        </div>
    </aside>

    <!-- Main Content -->
    <main class="main-content">
        <div class="page-header">
            <div class="breadcrumb">
                <a href="${pageContext.request.contextPath}/">Accueil</a>
                <span>/</span>
                <span>Tableau de bord</span>
            </div>
            <h1>Tableau de bord</h1>
            <p>Bienvenue sur le système de gestion du restaurant</p>
        </div>

        <!-- Statistiques rapides -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-label">🪑 Tables</div>
                <div class="stat-value">Gestion</div>
            </div>
            <div class="stat-card">
                <div class="stat-label">📋 Menu</div>
                <div class="stat-value">Plats</div>
            </div>
            <div class="stat-card">
                <div class="stat-label">🧾 Commandes</div>
                <div class="stat-value">Suivi</div>
            </div>
            <div class="stat-card">
                <div class="stat-label">📅 Réservations</div>
                <div class="stat-value">Planning</div>
            </div>
        </div>

        <!-- Modules -->
        <div class="form-card">
            <h3>Modules disponibles</h3>
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 16px;">
                <a href="${pageContext.request.contextPath}/tables" class="btn btn-primary btn-icon" style="padding: 20px; border-radius: 14px; text-decoration: none; flex-direction: column; gap: 10px; height: auto;">
                    <span style="font-size: 2rem;">🪑</span>
                    <span style="font-weight: 600;">Gestion des Tables</span>
                    <span style="font-size: 0.75rem; opacity: 0.7;">CRUD complet + occupation</span>
                </a>
                <a href="${pageContext.request.contextPath}/menu" class="btn btn-success btn-icon" style="padding: 20px; border-radius: 14px; text-decoration: none; flex-direction: column; gap: 10px; height: auto;">
                    <span style="font-size: 2rem;">📋</span>
                    <span style="font-weight: 600;">Gestion du Menu</span>
                    <span style="font-size: 0.75rem; opacity: 0.7;">Recherche et catalogue</span>
                </a>
                <a href="${pageContext.request.contextPath}/commandes" class="btn btn-warning btn-icon" style="padding: 20px; border-radius: 14px; text-decoration: none; flex-direction: column; gap: 10px; height: auto; color: #fff;">
                    <span style="font-size: 2rem;">🧾</span>
                    <span style="font-weight: 600;">Gestion des Commandes</span>
                    <span style="font-size: 0.75rem; opacity: 0.7;">Multi-plats + addition PDF</span>
                </a>
                <a href="${pageContext.request.contextPath}/rapport" class="btn btn-outline btn-icon" style="padding: 20px; border-radius: 14px; text-decoration: none; flex-direction: column; gap: 10px; height: auto;">
                    <span style="font-size: 2rem;">📊</span>
                    <span style="font-weight: 600;">Rapports</span>
                    <span style="font-size: 0.75rem; opacity: 0.7;">Stats et histogrammes</span>
                </a>
            </div>
        </div>
    </main>
</body>
</html>