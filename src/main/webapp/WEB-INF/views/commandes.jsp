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
                        <option value="${p.idplat}"><c:out value="${p.nomplat}" /> (<fmt:formatNumber value="${p.pu}" type="number" groupingUsed="true"/> Ar)</option>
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
                <span>Commandes</span>
            </div>
            <h1>Gestion des Commandes</h1>
            <p>Créez et suivez les commandes des clients</p>
        </div>

        <!-- Flash -->
        <c:if test="${not empty flash}">
            <div class="alert alert-${flash.type}">
                ${flash.type == 'success' ? '✅' : flash.type == 'error' ? '⚠️' : 'ℹ️'}
                <c:out value="${flash.message}" />
            </div>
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
                        <input type="text" id="idcom" name="idcom" value="${nextId}" placeholder="Ex: C001" required readonly style="background:#f1f5f9;">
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
                                    <c:out value="${t.idtable}" /> - <c:out value="${t.designation}" /> ${t.occupation ? '(Occupée)' : '(Libre)'}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                </div>

                <h4 style="margin-top:20px;margin-bottom:12px;color:#1a3a4a;">🛒 Plats commandés</h4>
                <div id="plats-container">
                    <div style="display:flex;gap:10px;align-items:center;">
                        <select name="idplat[]" required style="padding:10px 14px;border:1.5px solid #e2e8f0;border-radius:10px;font-size:0.9rem;flex:1;">
                            <option value="">Sélectionner un plat</option>
                            <c:forEach var="p" items="${plats}">
                                <option value="${p.idplat}"><c:out value="${p.nomplat}" /> (<fmt:formatNumber value="${p.pu}" type="number" groupingUsed="true"/> Ar)</option>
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

        <!-- Liste -->
        <div class="card">
            <div class="card-header">
                <h2>Liste des commandes</h2>
                <span class="badge">${commandes.size()} commande(s)</span>
            </div>
            <c:choose>
                <c:when test="${empty commandes}">
                    <div class="empty-state"><div class="empty-icon">🧾</div><p>Aucune commande trouvée.</p></div>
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
                                        <td><strong><c:out value="${c.idcom}" /></strong></td>
                                        <td><c:out value="${c.nomcli}" /></td>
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
                                        <td><c:out value="${c.idtable != null ? c.idtable : '—'}" /></td>
                                        <td><c:out value="${c.datecomAffichage}" /></td>
                                        <td>
                                            <div class="actions-group">
                                                <a href="${pageContext.request.contextPath}/addition?idcom=${c.idcom}" target="_blank" class="btn btn-primary btn-xs btn-icon">📄 PDF</a>
                                                <a href="#" class="btn btn-success btn-xs btn-icon"
                                                   onclick="confirmAction('Confirmer le paiement de la commande ${c.idcom} ?','${pageContext.request.contextPath}/commandes?action=payer&idcom=${c.idcom}');return false;">✅ Payer</a>
                                                <a href="#" class="btn btn-danger btn-xs btn-icon"
                                                   onclick="confirmAction('Supprimer la commande ${c.idcom} ?','${pageContext.request.contextPath}/commandes?action=delete&idcom=${c.idcom}');return false;">🗑️ Suppr.</a>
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