<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Commandes</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <script>
        function ajouterPlat() {
            const container = document.getElementById('plats-container');
            const index = container.children.length;
            const div = document.createElement('div');
            div.style.cssText = 'display:flex;gap:10px;align-items:center;margin-top:8px;';
            div.innerHTML = `
                <select name="idplat[]" required style="padding:10px 14px;border:1.5px solid #e2e8f0;border-radius:10px;font-size:0.9rem;flex:1;">
                    <option value="">Sélectionner un plat</option>
                    <c:forEach var="p" items="${plats}">
                        <option value="${p.idplat}">${p.nomplat} (<fmt:formatNumber value="${p.pu}" type="number" groupingUsed="true"/> Ar)</option>
                    </c:forEach>
                </select>
                <input type="number" name="quantite[]" placeholder="Qté" min="1" value="1" required style="padding:10px 14px;border:1.5px solid #e2e8f0;border-radius:10px;font-size:0.9rem;width:80px;">
                <button type="button" onclick="this.parentElement.remove()" class="btn btn-danger btn-xs">✕</button>
            `;
            container.appendChild(div);
        }
    </script>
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
            <a href="${pageContext.request.contextPath}/commandes" class="active">🧾 Commandes</a>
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
                <span>Commandes</span>
            </div>
            <h1>Gestion des Commandes</h1>
            <p>Créez et suivez les commandes des clients</p>
        </div>

        <!-- Message d'erreur -->
        <c:if test="${not empty erreur}">
            <div class="alert alert-error">⚠️ ${erreur}</div>
        </c:if>

        <!-- Filtre -->
        <div class="filter-bar">
            <form action="${pageContext.request.contextPath}/commandes" method="get" style="display:flex;gap:14px;align-items:flex-end;flex-wrap:wrap;">
                <div class="form-group">
                    <label for="dateDebut">Du</label>
                    <input type="date" id="dateDebut" name="dateDebut" value="${dateDebut}">
                </div>
                <div class="form-group">
                    <label for="dateFin">Au</label>
                    <input type="date" id="dateFin" name="dateFin" value="${dateFin}">
                </div>
                <button type="submit" class="btn btn-primary btn-icon">🔍 Filtrer</button>
                <a href="${pageContext.request.contextPath}/commandes" class="btn btn-outline">↩ Réinitialiser</a>
            </form>
        </div>

        <!-- Nouvelle commande -->
        <div class="form-card">
            <h3>➕ Nouvelle commande</h3>
            <form action="${pageContext.request.contextPath}/commandes" method="post">
                <div class="form-grid">
                    <div class="form-group">
                        <label for="idcom">ID Commande</label>
                        <input type="text" id="idcom" name="idcom" placeholder="Ex: C001" required>
                    </div>
                    <div class="form-group">
                        <label for="nomcli">Nom du client</label>
                        <input type="text" id="nomcli" name="nomcli" placeholder="Ex: Jean Dupont" required>
                    </div>
                    <div class="form-group">
                        <label for="typecom">Type</label>
                        <select id="typecom" name="typecom" required onchange="document.getElementById('table-group').style.display=this.value==='SUR_TABLE'?'block':'none'">
                            <option value="">Choisir...</option>
                            <option value="SUR_TABLE">Sur table</option>
                            <option value="A_EMPORTER">À emporter</option>
                        </select>
                    </div>
                    <div class="form-group" id="table-group" style="display:none;">
                        <label for="idtable">Table</label>
                        <select id="idtable" name="idtable">
                            <option value="">Sélectionner...</option>
                            <c:forEach var="t" items="${tables}">
                                <option value="${t.idtable}" ${t.occupation ? 'disabled' : ''}>
                                    ${t.idtable} - ${t.designation} ${t.occupation ? '(Occupée)' : '(Libre)'}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                </div>

                <h4 style="margin-top:20px;margin-bottom:12px;color:#1a3a4a;">🛒 Plats commandés</h4>
                <div id="plats-container">
                    <!-- Première ligne de plat -->
                    <div style="display:flex;gap:10px;align-items:center;">
                        <select name="idplat[]" required style="padding:10px 14px;border:1.5px solid #e2e8f0;border-radius:10px;font-size:0.9rem;flex:1;">
                            <option value="">Sélectionner un plat</option>
                            <c:forEach var="p" items="${plats}">
                                <option value="${p.idplat}">${p.nomplat} (<fmt:formatNumber value="${p.pu}" type="number" groupingUsed="true"/> Ar)</option>
                            </c:forEach>
                        </select>
                        <input type="number" name="quantite[]" placeholder="Qté" min="1" value="1" required style="padding:10px 14px;border:1.5px solid #e2e8f0;border-radius:10px;font-size:0.9rem;width:80px;">
                    </div>
                </div>

                <div style="display:flex;gap:10px;margin-top:16px;">
                    <button type="button" onclick="ajouterPlat()" class="btn btn-outline btn-icon">➕ Ajouter un plat</button>
                    <button type="submit" class="btn btn-success btn-icon">💾 Créer la commande</button>
                </div>
            </form>
        </div>

        <!-- Liste des commandes -->
        <div class="card">
            <div class="card-header">
                <h2>Liste des commandes</h2>
                <span class="badge">${commandes.size()} commande(s)</span>
            </div>
            <c:choose>
                <c:when test="${empty commandes}">
                    <div class="empty-state">
                        <div class="empty-icon">🧾</div>
                        <p>Aucune commande trouvée.</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="table-wrapper">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Client</th>
                                    <th>Type</th>
                                    <th>Table</th>
                                    <th>Date</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="c" items="${commandes}">
                                    <tr>
                                        <td><strong>${c.idcom}</strong></td>
                                        <td>${c.nomcli}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${c.typecom == 'SUR_TABLE'}">
                                                    <span class="status-badge sur-table"><span class="dot"></span> Sur table</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="status-badge emporter"><span class="dot"></span> À emporter</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>${c.idtable != null ? c.idtable : '—'}</td>
                                        <td>${c.datecomAffichage}</td>
                                        <td>
                                            <div class="actions-group">
                                                <!-- BOUTON ADDITION PDF -->
                                                <a href="${pageContext.request.contextPath}/addition?idcom=${c.idcom}" 
                                                   target="_blank" class="btn btn-primary btn-xs btn-icon" data-tooltip="Télécharger l'addition PDF">
                                                    📄 PDF
                                                </a>
                                                <!-- BOUTON PAYER -->
                                                <a href="${pageContext.request.contextPath}/commandes?action=payer&idcom=${c.idcom}" 
                                                   class="btn btn-success btn-xs btn-icon"
                                                   onclick="return confirm('Confirmer le paiement de la commande ${c.idcom} ?')" data-tooltip="Marquer comme payée">
                                                    ✅ Payer
                                                </a>
                                                <!-- BOUTON SUPPRIMER -->
                                                <a href="${pageContext.request.contextPath}/commandes?action=delete&idcom=${c.idcom}" 
                                                   class="btn btn-danger btn-xs btn-icon"
                                                   onclick="return confirm('Supprimer la commande ${c.idcom} ?')" data-tooltip="Supprimer">
                                                    🗑️ Suppr.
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