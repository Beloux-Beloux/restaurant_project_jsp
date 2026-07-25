<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion du Menu</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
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
            <a href="${pageContext.request.contextPath}/menu" class="active">📋 Menu</a>
            <a href="${pageContext.request.contextPath}/commandes">🧾 Commandes</a>
            <a href="${pageContext.request.contextPath}/reservations">📅 Réservations</a>
            <a href="${pageContext.request.contextPath}/rapport">📊 Rapport</a>
        </nav>
        <div class="sidebar-footer">&copy; 2026 Restaurant Management System</div>
    </aside>

    <main class="main-content">
        <div class="page-header">
            <div class="breadcrumb">
                <a href="${pageContext.request.contextPath}/">Accueil</a>
                <span>/</span>
                <span>Menu</span>
            </div>
            <h1>Gestion du Menu</h1>
            <p>Catalogue des plats proposés par le restaurant</p>
        </div>

        <!-- Barre de recherche -->
        <div class="filter-bar">
            <form action="${pageContext.request.contextPath}/menu" method="get" style="display:flex; gap:14px; align-items:flex-end; width:100%;">
                <div class="form-group" style="flex:1;">
                    <label for="keyword">Rechercher un plat</label>
                    <input type="text" id="keyword" name="keyword" value="${keyword}" placeholder="Nom du plat...">
                </div>
                <button type="submit" class="btn btn-primary btn-icon">🔍 Rechercher</button>
                <a href="${pageContext.request.contextPath}/menu" class="btn btn-outline">↩ Réinitialiser</a>
            </form>
        </div>

        <!-- Formulaire -->
        <div class="form-card">
            <h3>${not empty editPlat ? '✏️ Modifier le plat' : '➕ Nouveau plat'}</h3>
            <form action="${pageContext.request.contextPath}/menu" method="post" class="form-grid">
                <input type="hidden" name="action" value="${not empty editPlat ? 'update' : 'create'}">
                <div class="form-group">
                    <label for="idplat">ID Plat</label>
                    <input type="text" id="idplat" name="idplat" value="${editPlat.idplat}" 
                           placeholder="Ex: P001" required
                           ${not empty editPlat ? 'readonly style="background:#f1f5f9;"' : ''}>
                </div>
                <div class="form-group">
                    <label for="nomplat">Nom du plat</label>
                    <input type="text" id="nomplat" name="nomplat" value="${editPlat.nomplat}" 
                           placeholder="Ex: Poulet rôti" required>
                </div>
                <div class="form-group">
                    <label for="pu">Prix unitaire (Ar)</label>
                    <input type="number" id="pu" name="pu" value="${editPlat.pu}" 
                           placeholder="Ex: 15000" min="0" required>
                </div>
                <div style="display:flex; gap:10px; align-items:flex-end;">
                    <button type="submit" class="btn btn-primary btn-icon">
                        ${not empty editPlat ? '✏️ Mettre à jour' : '💾 Enregistrer'}
                    </button>
                    <c:if test="${not empty editPlat}">
                        <a href="${pageContext.request.contextPath}/menu" class="btn btn-outline">↩ Annuler</a>
                    </c:if>
                </div>
            </form>
        </div>

        <!-- Liste -->
        <div class="card">
            <div class="card-header">
                <h2>Catalogue des plats</h2>
                <span class="badge">${plats.size()} plat(s)</span>
            </div>
            <c:choose>
                <c:when test="${empty plats}">
                    <div class="empty-state">
                        <div class="empty-icon">📋</div>
                        <p>Aucun plat trouvé.</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="table-wrapper">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Nom du plat</th>
                                    <th>Prix unitaire (Ar)</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="p" items="${plats}">
                                    <tr>
                                        <td><strong>${p.idplat}</strong></td>
                                        <td>${p.nomplat}</td>
                                        <td><fmt:formatNumber value="${p.pu}" type="number" groupingUsed="true" /></td>
                                        <td>
                                            <div class="actions-group">
                                                <!-- BOUTON MODIFIER -->
                                                <a href="${pageContext.request.contextPath}/menu?action=edit&idplat=${p.idplat}" 
                                                   class="btn btn-warning btn-xs btn-icon" data-tooltip="Modifier">
                                                    ✏️ Modifier
                                                </a>
                                                <!-- BOUTON SUPPRIMER -->
                                                <a href="${pageContext.request.contextPath}/menu?action=delete&idplat=${p.idplat}" 
                                                   class="btn btn-danger btn-xs btn-icon"
                                                   onclick="return confirm('Supprimer ${p.nomplat} ?')" data-tooltip="Supprimer">
                                                    🗑️ Supprimer
                                                </a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </main>
</body>
</html>