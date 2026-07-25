<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    com.restaurant.util.Flasher.FlashMessage flash = com.restaurant.util.Flasher.consume(request);
    if (flash != null) request.setAttribute("flash", flash);
%>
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
            <div style="margin-top:20px;border-top:1px solid rgba(255,255,255,0.08);padding-top:16px;">
                <a href="${pageContext.request.contextPath}/logout" style="color:rgba(255,255,255,0.5);">🚪 Déconnexion</a>
            </div>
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

        <!-- Flash -->
        <c:if test="${not empty flash}">
            <div class="alert alert-${flash.type}">
                ${flash.type == 'success' ? '✅' : flash.type == 'error' ? '⚠️' : 'ℹ️'}
                <c:out value="${flash.message}" />
            </div>
        </c:if>

        <div class="alert alert-info">
            ℹ️ Chaque réservation bloque la table pendant <strong>2 heures</strong> à partir de l'heure choisie.
        </div>

        <!-- Formulaire -->
        <div class="form-card">
            <h3><c:choose>
                <c:when test="${not empty editReserv}">✏️ Modifier la réservation</c:when>
                <c:otherwise>➕ Nouvelle réservation</c:otherwise>
            </c:choose></h3>
            <form action="${pageContext.request.contextPath}/reservations" method="post" class="form-grid">
                <input type="hidden" name="action" value="${not empty editReserv ? 'update' : 'create'}">
                <div class="form-group">
                    <label for="idreserv">ID Réservation</label>
                    <input type="text" id="idreserv" name="idreserv"
                           value="${not empty editReserv ? editReserv.idreserv : nextId}"
                           placeholder="Ex: R001" required
                           ${not empty editReserv ? 'readonly style="background:#f1f5f9;"' : ''}>
                </div>
                <div class="form-group">
                    <label for="nomcli">Nom du client</label>
                    <input type="text" id="nomcli" name="nomcli"
                           value="<c:out value="${editReserv.nomcli}" />"
                           placeholder="Ex: Marie Martin" required>
                </div>
                <div class="form-group">
                    <label for="idtable">Table</label>
                    <select id="idtable" name="idtable" required>
                        <option value="">Sélectionner...</option>
                        <c:forEach var="t" items="${tables}">
                            <option value="${t.idtable}" ${editReserv.idtable == t.idtable ? 'selected' : ''}>
                                <c:out value="${t.idtable}" /> - <c:out value="${t.designation}" />
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label for="dateReserve">Date et heure réservée</label>
                    <input type="datetime-local" id="dateReserve" name="dateReserve"
                           value="${editReserv != null ? editReserv.dateReserve.toLocalDate().toString() + 'T' + editReserv.dateReserve.toLocalTime().toString() : ''}" required>
                </div>
                <div style="display:flex;gap:10px;align-items:flex-end;">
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
                    <div class="empty-state"><div class="empty-icon">📅</div><p>Aucune réservation.</p></div>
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
                                        <td><strong><c:out value="${r.idreserv}" /></strong></td>
                                        <td><c:out value="${r.nomcli}" /></td>
                                        <td><c:out value="${r.idtable}" /></td>
                                        <td><c:out value="${r.dateReserveAffichage}" /></td>
                                        <td><c:out value="${r.dateDeReservAffichage}" /></td>
                                        <td>
                                            <div class="actions-group">
                                                <a href="${pageContext.request.contextPath}/reservations?action=edit&idreserv=${r.idreserv}"
                                                   class="btn btn-warning btn-xs btn-icon">✏️ Modifier</a>
                                                <a href="#" class="btn btn-danger btn-xs btn-icon"
                                                   onclick="confirmAction('Annuler la réservation ${r.idreserv} ?','${pageContext.request.contextPath}/reservations?action=delete&idreserv=${r.idreserv}');return false;">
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

    <!-- Modal -->
    <div id="confirmModal" class="modal-overlay" style="display:none;">
        <div class="modal-box">
            <h3>Confirmation</h3>
            <p id="confirmMsg"></p>
            <div style="display:flex;gap:10px;justify-content:flex-end;margin-top:20px;">
                <button onclick="closeModal()" class="btn btn-outline">Annuler</button>
                <a href="#" id="confirmYes" class="btn btn-danger">Confirmer</a>
            </div>
        </div>
    </div>
    <script>
        function confirmAction(msg, url) {
            document.getElementById('confirmMsg').textContent = msg;
            document.getElementById('confirmYes').href = url;
            document.getElementById('confirmModal').style.display = 'flex';
        }
        function closeModal() { document.getElementById('confirmModal').style.display = 'none'; }
        document.getElementById('confirmModal').addEventListener('click', function(e) {
            if (e.target === this) closeModal();
        });
    </script>
    <style>
        .modal-overlay {
            position:fixed;top:0;left:0;width:100%;height:100%;
            background:rgba(0,0,0,0.4);backdrop-filter:blur(4px);
            display:flex;align-items:center;justify-content:center;z-index:9999;
        }
        .modal-box {
            background:#fff;border-radius:16px;padding:32px;
            max-width:440px;width:90%;box-shadow:0 20px 60px rgba(0,0,0,0.2);
        }
        .modal-box h3 { margin-bottom:12px;color:#1a3a4a; }
    </style>
</body>
</html>