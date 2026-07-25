<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des Commandes</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <h1>Gestion des Commandes</h1>

    <c:if test="${not empty erreur}">
        <p style="color:red; font-weight:bold;">${erreur}</p>
    </c:if>

    <!-- Filtre par date -->
    <form action="${pageContext.request.contextPath}/commandes" method="get" class="form-inline">
        <label>Du : <input type="date" name="dateDebut" value="${dateDebut}"></label>
        <label>Au : <input type="date" name="dateFin" value="${dateFin}"></label>
        <button type="submit">Filtrer</button>
        <a href="${pageContext.request.contextPath}/commandes">Réinitialiser</a>
    </form>

    <!-- Formulaire de création de commande -->
    <form action="${pageContext.request.contextPath}/commandes" method="post">
        <div class="form-inline">
            <input type="text" name="idcom" placeholder="ID Commande" required>
            <input type="text" name="nomcli" placeholder="Nom du client" required>
            <select name="typecom" id="typecom" onchange="toggleTable()">
                <option value="SUR_TABLE">Sur table</option>
                <option value="A_EMPORTER">À emporter</option>
            </select>
            <select name="idtable" id="idtable-select">
                <option value="">-- Choisir une table --</option>
                <c:forEach var="t" items="${tables}">
                    <option value="${t.idtable}" ${t.occupation ? 'disabled' : ''}>
                        ${t.idtable} - ${t.designation} ${t.occupation ? '(occupée)' : ''}
                    </option>
                </c:forEach>
            </select>
        </div>

        <h3>Plats commandés</h3>
        <div id="lignes-container"></div>
        <button type="button" onclick="ajouterLigne()">+ Ajouter un plat</button>
        <br><br>
        <button type="submit">Créer la commande</button>
    </form>

    <hr>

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
                <td>${c.idcom}</td>
                <td>${c.nomcli}</td>
                <td>${c.typecom == 'SUR_TABLE' ? 'Sur table' : 'À emporter'}</td>
                <td>${c.idtable}</td>
                <td>${c.datecomAffichage}</td>
                <td>
                    <a href="${pageContext.request.contextPath}/addition?idcom=${c.idcom}" target="_blank">Addition PDF</a>
                    |
                    <a href="${pageContext.request.contextPath}/commandes?action=payer&idcom=${c.idcom}"
                       onclick="return confirm('Marquer comme payée et libérer la table ?');">Payer</a>
                    |
                    <a href="${pageContext.request.contextPath}/commandes?action=delete&idcom=${c.idcom}"
                       onclick="return confirm('Supprimer cette commande ?');">Supprimer</a>
                </td>
            </tr>
        </c:forEach>
        <c:if test="${empty commandes}">
            <tr><td colspan="6">Aucune commande trouvée.</td></tr>
        </c:if>
        </tbody>
    </table>
</div>

<script>
    const plats = [
        <c:forEach var="p" items="${plats}" varStatus="status">
            { id: "${p.idplat}", nom: "${p.nomplat}", pu: ${p.pu} }${status.last ? '' : ','}
        </c:forEach>
    ];

    function toggleTable() {
        const type = document.getElementById('typecom').value;
        const tableSelect = document.getElementById('idtable-select');
        tableSelect.style.display = (type === 'SUR_TABLE') ? 'inline-block' : 'none';
        tableSelect.required = (type === 'SUR_TABLE');
    }

    function ajouterLigne() {
        const container = document.getElementById('lignes-container');
        const div = document.createElement('div');
        div.className = 'form-inline';

        let options = '<option value="">-- Plat --</option>';
        plats.forEach(p => {
            options += `<option value="${p.id}">${p.nom} (${p.pu} Ar)</option>`;
        });

        div.innerHTML = `
            <select name="idplat[]">${options}</select>
            <input type="number" name="quantite[]" min="1" value="1" style="width:70px;">
            <button type="button" onclick="this.parentElement.remove()">Retirer</button>
        `;
        container.appendChild(div);
    }

    // Une première ligne par défaut
    document.addEventListener('DOMContentLoaded', () => {
        toggleTable();
        ajouterLigne();
    });
</script>
</body>
</html>
