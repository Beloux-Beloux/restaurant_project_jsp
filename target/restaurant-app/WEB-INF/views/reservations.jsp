<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Réservations</title>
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
            <a href="${pageContext.request.contextPath}/menu">📋 Menu</a>
            <a href="${pageContext.request.contextPath}/commandes">🧾 Commandes</a>
            <a href="${pageContext.request.contextPath}/reservations" class="active">📅 Réservations</a>
            <a href="${pageContext.request.contextPath}/rapport">📊 Rapport</a>
        </nav>
        <div class="sidebar-footer">&copy; 2026 Restaurant Management System</div>
    </aside>

    <main class="main-content">
        <div class="page-header">
            <div class="breadcrumb">
                <a href="${pageContext.request.contextPath}/">Accueil</a>
                <span>/</span>
                <span>Réservations</span>
            </div>
            <h1>Gestion des Réservations</h1>
            <p>Planifiez et gérez les réservations des clients</p>
        </div>

        <!-- Message d'erreur -->
        <c:if test="${not empty erreur}">
            <div class="alert alert-error">⚠️ ${erreur}</div>
        </c:if>

        <!-- Info -->
        <div class="alert alert-info">
            ℹ️ Chaque réservation bloque la table pendant <strong>2 heures</strong> à partir de l'heure choisie.
        </div>

        <!-- Formulaire -->
        <div class="form-card">
            <h3>${not empty editReserv ? '✏️ Modifier la réservation' : '➕ Nouvelle réservation'}</h3>
            <form action="${pageContext.request.contextPath}/reservations" method="post" class="form-grid">
                <input type="hidden" name="action" value="${not empty editReserv ? 'update' : 'create'}">
                <div class="form-group">
                    <label for="idreserv">ID Réservation</label>
                    <input type="text" id="idreserv" name="idreserv" value="${editReserv.idreserv}" 
                           placeholder="Ex: R001" required
                           ${not empty editReserv ? 'readonly style="background:#f1f5f9;"' : ''}>
                </div>
                <div class="form-group">
                    <label for="nomcli">Nom du client</label>
                    <input type="text" id="nomcli" name="nomcli" value="${editReserv.nomcli}" 
                           placeholder="Ex: Marie Martin" required>
                </div>
                <div class="form-group">
                    <label for="idtable">Table</label>
                    <select id="idtable" name="idtable" required>
                        <option value="">Sélectionner...</option>
                        <c:forEach var="t" items="${tables}">
                            <option value="${t.idtable}" ${editReserv.idtable == t.idtable ? 'selected' : ''}>
                                ${t.idtable} - ${t.designation}
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label for="dateReserve">Date et heure réservée</label>
                    <input type="datetime-local" id="dateReserve" name="dateReserve" 
                           value="${editReserv != null ? editReserv.dateReserve.toLocalDate().toString() + 'T' + editReserv.dateReserve.toLocalTime().toString() : ''}" required>
                </div>
                <div style="display:flex; gap:10px; align-items:flex-end;">
                    <button type="submit" class="btn btn-primary btn-icon">
                        ${not empty editReserv ? '✏️ Mettre à jour' : '💾 Réserver'}
                    </button>
                    <c:if test="${not empty editReserv}">
                        <a href="${pageContext.request.contextPath}/reservations" class="btn btn-outline">↩ Annuler</a>
                    </c:if>
                </div>
            </form>
        </div>

        <!-- Liste -->
        <div class="card">
            <div class="card-header">
                <h2>Liste des réservations</h2>
                <span class="badge">${reservations.size()} réservation(s)</span>
            </div>
            <c:choose>
                <c:when test="${empty reservations}">
                    <div class="empty-state">
                        <div class="empty-icon">📅</div>
                        <p>Aucune réservation.</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="table-wrapper">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Client</th>
                                    <th>Table</th>
                                    <th>Créneau réservé</th>
                                    <th>Réservé le</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="r" items="${reservations}">
                                    <tr>
                                        <td><strong>${r.idreserv}</strong></td>
                                        <td>${r.nomcli}</td>
                                        <td>${r.idtable}</td>
                                        <td>${r.dateReserveAffichage}</td>
                                        <td>${r.dateDeReservAffichage}</td>
                                        <td>
                                            <div class="actions-group">
                                                <!-- BOUTON MODIFIER -->
                                                <a href="${pageContext.request.contextPath}/reservations?action=edit&idreserv=${r.idreserv}" 
                                                   class="btn btn-warning btn-xs btn-icon" data-tooltip="Modifier">
                                                    ✏️ Modifier
                                                </a>
                                                <!-- BOUTON ANNULER -->
                                                <a href="${pageContext.request.contextPath}/reservations?action=delete&idreserv=${r.idreserv}" 
                                                   class="btn btn-danger btn-xs btn-icon"
                                                   onclick="return confirm('Annuler la réservation ${r.idreserv} ?')" data-tooltip="Annuler">
                                                    🗑️ Annuler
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