<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Tables</title>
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
            <a href="${pageContext.request.contextPath}/tables" class="active">🪑 Tables</a>
            <a href="${pageContext.request.contextPath}/menu">📋 Menu</a>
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
                <span>Tables</span>
            </div>
            <h1>Gestion des Tables</h1>
            <p>Ajoutez, modifiez ou supprimez les tables du restaurant</p>
        </div>

        <!-- Formulaire d'ajout / modification -->
        <c:set var="editTable" value="${empty editTable ? null : editTable}" />
        <div class="form-card" id="form-card">
            <h3>
                <c:choose>
                    <c:when test="${not empty editTable}">✏️ Modifier la table</c:when>
                    <c:otherwise>➕ Nouvelle table</c:otherwise>
                </c:choose>
            </h3>
            <form action="${pageContext.request.contextPath}/tables" method="post" class="form-grid">
                <input type="hidden" name="action" value="${not empty editTable ? 'update' : 'create'}">
                <div class="form-group">
                    <label for="idtable">ID Table</label>
                    <input type="text" id="idtable" name="idtable" 
                           value="${editTable.idtable}" 
                           placeholder="Ex: T01" required
                           ${not empty editTable ? 'readonly style="background:#f1f5f9;"' : ''}>
                </div>
                <div class="form-group">
                    <label for="designation">Désignation</label>
                    <input type="text" id="designation" name="designation" 
                           value="${editTable.designation}" 
                           placeholder="Ex: Table près de la fenêtre" required>
                </div>
                <div class="form-group">
                    <label>Statut</label>
                    <div class="checkbox-group">
                        <input type="checkbox" id="occupation" name="occupation" 
                               ${editTable.occupation ? 'checked' : ''}>
                        <label for="occupation" style="font-weight:400;">Occupée</label>
                    </div>
                </div>
                <div style="display: flex; gap: 10px; align-items: flex-end;">
                    <button type="submit" class="btn btn-primary btn-icon">
                        ${not empty editTable ? '✏️ Mettre à jour' : '💾 Enregistrer'}
                    </button>
                    <c:if test="${not empty editTable}">
                        <a href="${pageContext.request.contextPath}/tables" class="btn btn-outline">↩ Annuler</a>
                    </c:if>
                </div>
            </form>
        </div>

        <!-- Liste des tables -->
        <div class="card">
            <div class="card-header">
                <h2>Liste des tables</h2>
                <span class="badge">${tables.size()} table(s)</span>
            </div>
            <c:choose>
                <c:when test="${empty tables}">
                    <div class="empty-state">
                        <div class="empty-icon">🪑</div>
                        <p>Aucune table enregistrée. Ajoutez-en une ci-dessus.</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="table-wrapper">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Désignation</th>
                                    <th>Statut</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="t" items="${tables}">
                                    <tr>
                                        <td><strong>${t.idtable}</strong></td>
                                        <td>${t.designation}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${t.occupation}">
                                                    <span class="status-badge occupee"><span class="dot"></span> Occupée</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="status-badge libre"><span class="dot"></span> Libre</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <div class="actions-group">
                                                <!-- BOUTON MODIFIER -->
                                                <a href="${pageContext.request.contextPath}/tables?action=edit&idtable=${t.idtable}" 
                                                   class="btn btn-warning btn-xs btn-icon" data-tooltip="Modifier">
                                                    ✏️ Modifier
                                                </a>
                                                <!-- BOUTON SUPPRIMER -->
                                                <a href="${pageContext.request.contextPath}/tables?action=delete&idtable=${t.idtable}" 
                                                   class="btn btn-danger btn-xs btn-icon"
                                                   onclick="return confirm('Supprimer la table ${t.idtable} ?')" data-tooltip="Supprimer">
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