<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    com.restaurant.util.Flasher.FlashMessage flash = com.restaurant.util.Flasher.consume(request);
    if (flash != null) request.setAttribute("flash", flash);
%>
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
                <span>Tables</span>
            </div>
            <h1>Gestion des Tables</h1>
            <p>Ajoutez, modifiez ou supprimez les tables du restaurant</p>
        </div>

        <!-- Flash message -->
        <c:if test="${not empty flash}">
            <div class="alert alert-${flash.type}">
                ${flash.type == 'success' ? '✅' : flash.type == 'error' ? '⚠️' : 'ℹ️'}
                <c:out value="${flash.message}" />
            </div>
        </c:if>

        <!-- Formulaire -->
        <div class="form-card" id="form-card">
            <h3><c:choose>
                <c:when test="${not empty editTable}">✏️ Modifier la table</c:when>
                <c:otherwise>➕ Nouvelle table</c:otherwise>
            </c:choose></h3>
            <form action="${pageContext.request.contextPath}/tables" method="post" class="form-grid">
                <input type="hidden" name="action" value="${not empty editTable ? 'update' : 'create'}">
                <div class="form-group">
                    <label for="idtable">ID Table</label>
                    <input type="text" id="idtable" name="idtable"
                           value="${not empty editTable ? editTable.idtable : nextId}"
                           placeholder="Ex: T001" required
                           ${not empty editTable ? 'readonly style="background:#f1f5f9;"' : ''}>
                </div>
                <div class="form-group">
                    <label for="designation">Désignation</label>
                    <input type="text" id="designation" name="designation"
                           value="<c:out value="${editTable.designation}" />"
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
                <div style="display:flex;gap:10px;align-items:flex-end;">
                    <button type="submit" class="btn btn-primary btn-icon">
                        ${not empty editTable ? '✏️ Mettre à jour' : '💾 Enregistrer'}
                    </button>
                    <c:if test="${not empty editTable}">
                        <a href="${pageContext.request.contextPath}/tables" class="btn btn-outline">↩ Annuler</a>
                    </c:if>
                </div>
            </form>
        </div>

        <!-- Liste -->
        <div class="card">
            <div class="card-header">
                <h2>Liste des tables</h2>
                <span class="badge">${tables.size()} table(s)</span>
            </div>
            <c:choose>
                <c:when test="${empty tables}">
                    <div class="empty-state">
                        <div class="empty-icon">🪑</div>
                        <p>Aucune table enregistrée.</p>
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
                                        <td><strong><c:out value="${t.idtable}" /></strong></td>
                                        <td><c:out value="${t.designation}" /></td>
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
                                                <a href="${pageContext.request.contextPath}/tables?action=edit&idtable=${t.idtable}"
                                                   class="btn btn-warning btn-xs btn-icon">✏️ Modifier</a>
                                                <a href="#" class="btn btn-danger btn-xs btn-icon"
                                                   onclick="confirmAction('Supprimer la table ${t.idtable} ?','${pageContext.request.contextPath}/tables?action=delete&idtable=${t.idtable}');return false;">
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

    <!-- Modal de confirmation -->
    <div id="confirmModal" class="modal-overlay" style="display:none;">
        <div class="modal-box">
            <h3>Confirmation</h3>
            <p id="confirmMsg"></p>
            <div style="display:flex;gap:10px;justify-content:flex-end;margin-top:20px;">
                <button onclick="closeModal()" class="btn btn-outline">Annuler</button>
                <a href="#" id="confirmYes" class="btn btn-danger">Oui, supprimer</a>
            </div>
        </div>
    </div>
    <script>
        function confirmAction(msg, url) {
            document.getElementById('confirmMsg').textContent = msg;
            document.getElementById('confirmYes').href = url;
            document.getElementById('confirmModal').style.display = 'flex';
        }
        function closeModal() {
            document.getElementById('confirmModal').style.display = 'none';
        }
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
            animation:fadeIn 0.2s ease;
        }
        .modal-box h3 { margin-bottom:12px;color:#1a3a4a; }
    </style>
</body>
</html>