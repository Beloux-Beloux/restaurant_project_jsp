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
                <span>Menu</span>
            </div>
            <h1>Gestion du Menu</h1>
            <p>Catalogue des plats proposés par le restaurant</p>
        </div>

        <!-- Flash -->
        <c:if test="${not empty flash}">
            <div class="alert alert-${flash.type}">
                ${flash.type == 'success' ? '✅' : flash.type == 'error' ? '⚠️' : 'ℹ️'}
                <c:out value="${flash.message}" />
            </div>
        </c:if>

        <!-- Recherche -->
        <div class="filter-bar">
            <form action="${pageContext.request.contextPath}/menu" method="get" style="display:flex;gap:14px;align-items:flex-end;width:100%;">
                <div class="form-group" style="flex:1;">
                    <label for="keyword">Rechercher un plat</label>
                    <input type="text" id="keyword" name="keyword" value="<c:out value="${keyword}" />" placeholder="Nom du plat...">
                </div>
                <button type="submit" class="btn btn-primary btn-icon">🔍 Rechercher</button>
                <a href="${pageContext.request.contextPath}/menu" class="btn btn-outline">↩ Réinitialiser</a>
            </form>
        </div>

        <!-- Formulaire -->
        <div class="form-card">
            <h3><c:choose>
                <c:when test="${not empty editPlat}">✏️ Modifier le plat</c:when>
                <c:otherwise>➕ Nouveau plat</c:otherwise>
            </c:choose></h3>
            <form action="${pageContext.request.contextPath}/menu" method="post" class="form-grid">
                <input type="hidden" name="action" value="${not empty editPlat ? 'update' : 'create'}">
                <div class="form-group">
                    <label for="idplat">ID Plat</label>
                    <input type="text" id="idplat" name="idplat"
                           value="${not empty editPlat ? editPlat.idplat : nextId}"
                           placeholder="Ex: P001" required
                           ${not empty editPlat ? 'readonly style="background:#f1f5f9;"' : ''}>
                </div>
                <div class="form-group">
                    <label for="nomplat">Nom du plat</label>
                    <input type="text" id="nomplat" name="nomplat"
                           value="<c:out value="${editPlat.nomplat}" />"
                           placeholder="Ex: Poulet rôti" required>
                </div>
                <div class="form-group">
                    <label for="pu">Prix unitaire (Ar)</label>
                    <input type="number" id="pu" name="pu"
                           value="${editPlat.pu}"
                           placeholder="Ex: 15000" min="0" required>
                </div>
                <div style="display:flex;gap:10px;align-items:flex-end;">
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
                    <div class="empty-state"><div class="empty-icon">📋</div><p>Aucun plat trouvé.</p></div>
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
                                        <td><strong><c:out value="${p.idplat}" /></strong></td>
                                        <td><c:out value="${p.nomplat}" /></td>
                                        <td><fmt:formatNumber value="${p.pu}" type="number" groupingUsed="true" /></td>
                                        <td>
                                            <div class="actions-group">
                                                <a href="${pageContext.request.contextPath}/menu?action=edit&idplat=${p.idplat}"
                                                   class="btn btn-warning btn-xs btn-icon">✏️ Modifier</a>
                                                <a href="#" class="btn btn-danger btn-xs btn-icon"
                                                   onclick="confirmAction('Supprimer ${p.nomplat} ?','${pageContext.request.contextPath}/menu?action=delete&idplat=${p.idplat}');return false;">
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

    <!-- Modal -->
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
            animation:fadeIn 0.2s ease;
        }
        .modal-box h3 { margin-bottom:12px;color:#1a3a4a; }
    </style>
</body>
</html>