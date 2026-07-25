<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion du Menu</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <h1>Gestion du Menu</h1>

    <form action="${pageContext.request.contextPath}/menu" method="get" class="form-inline">
        <input type="text" name="keyword" placeholder="Rechercher un plat..." value="${keyword}">
        <button type="submit">Rechercher</button>
        <a href="${pageContext.request.contextPath}/menu">Réinitialiser</a>
    </form>

    <form action="${pageContext.request.contextPath}/menu" method="post" class="form-inline">
        <input type="text" name="idplat" placeholder="ID Plat" required>
        <input type="text" name="nomplat" placeholder="Nom du plat" required>
        <input type="number" name="pu" placeholder="Prix unitaire (Ar)" required min="0">
        <button type="submit">Enregistrer</button>
    </form>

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
                <td>${p.idplat}</td>
                <td>${p.nomplat}</td>
                <td><fmt:formatNumber value="${p.pu}" type="number" groupingUsed="true"/></td>
                <td>
                    <a href="${pageContext.request.contextPath}/menu?action=delete&idplat=${p.idplat}"
                       onclick="return confirm('Supprimer ce plat ?');">Supprimer</a>
                </td>
            </tr>
        </c:forEach>
        <c:if test="${empty plats}">
            <tr><td colspan="4">Aucun plat trouvé.</td></tr>
        </c:if>
        </tbody>
    </table>
</div>
</body>
</html>
