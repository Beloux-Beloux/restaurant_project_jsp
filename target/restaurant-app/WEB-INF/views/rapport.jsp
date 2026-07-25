<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rapport & Statistiques</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
</head>
<body>
    <aside class="sidebar">
        <div class="sidebar-header">
            <a href="${pageContext.request.contextPath}/" class="logo">
                <div class="logo-icon">R</div>
                <div><h2>Restaurant</h2><small>Système de gestion</small></div>
            </a>
        </div>
        <nav class="sidebar-nav">
            <div class="nav-label">Navigation</div>
            <a href="${pageContext.request.contextPath}/">🏠 Tableau de bord</a>
            <a href="${pageContext.request.contextPath}/tables">🪑 Tables</a>
            <a href="${pageContext.request.contextPath}/menu">📋 Menu</a>
            <a href="${pageContext.request.contextPath}/commandes">🧾 Commandes</a>
            <a href="${pageContext.request.contextPath}/reservations">📅 Réservations</a>
            <a href="${pageContext.request.contextPath}/rapport" class="active">📊 Rapport</a>
        </nav>
        <div class="sidebar-footer">&copy; 2026 Restaurant Management System</div>
    </aside>

    <main class="main-content">
        <div class="page-header">
            <div class="breadcrumb">
                <a href="${pageContext.request.contextPath}/">Accueil</a>
                <span>/</span>
                <span>Rapports</span>
            </div>
            <h1>Rapport & Statistiques</h1>
            <p>Analyse des performances du restaurant</p>
        </div>

        <!-- Statistique clé -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-label">💰 Recette totale</div>
                <div class="stat-value"><fmt:formatNumber value="${recetteTotale}" type="number" groupingUsed="true"/> Ar</div>
            </div>
        </div>

        <!-- Histogramme -->
        <div class="card">
            <div class="card-header">
                <h2>📊 Recettes des 6 derniers mois</h2>
            </div>
            <div style="max-width:100%;height:320px;">
                <canvas id="chartRecette"></canvas>
            </div>
        </div>

        <!-- Top 10 -->
        <div class="card">
            <div class="card-header">
                <h2>🏆 Top 10 des plats les plus vendus</h2>
            </div>
            <c:choose>
                <c:when test="${empty top10}">
                    <div class="empty-state">
                        <div class="empty-icon">📋</div>
                        <p>Aucune vente enregistrée pour le moment.</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="table-wrapper">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>#</th>
                                    <th>ID Plat</th>
                                    <th>Nom du plat</th>
                                    <th>Quantité totale vendue</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="item" items="${top10}" varStatus="status">
                                    <tr>
                                        <td><strong>${status.count}</strong></td>
                                        <td>${item[0]}</td>
                                        <td>${item[1]}</td>
                                        <td><strong>${item[2]}</strong></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </main>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const labels = [${moisLabels}];
            const values = [${moisValeurs}];
            
            if (labels.length > 0 && values.length > 0) {
                const ctx = document.getElementById('chartRecette').getContext('2d');
                new Chart(ctx, {
                    type: 'bar',
                    data: {
                        labels: labels,
                        datasets: [{
                            label: 'Recette (Ar)',
                            data: values,
                            backgroundColor: 'rgba(44, 95, 122, 0.7)',
                            borderColor: '#2c5f7a',
                            borderWidth: 2,
                            borderRadius: 6,
                        }]
                    },
                    options: {
                        responsive: true,
                        maintainAspectRatio: false,
                        plugins: {
                            legend: { display: false }
                        },
                        scales: {
                            y: {
                                beginAtZero: true,
                                ticks: {
                                    callback: function(value) {
                                        return value.toLocaleString('fr-FR') + ' Ar';
                                    }
                                }
                            }
                        }
                    }
                });
            }
        });
    </script>
</body>
</html>