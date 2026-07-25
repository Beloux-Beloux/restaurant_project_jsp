<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des Tables</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <h1>Gestion des Tables</h1>

    <form action="${pageContext.request.contextPath}/tables" method="post" class="form-inline">
        <input type="text" name="idtable" placeholder="ID Table" required>
        <input type="text" name="designation" placeholder="Désignation" required>
        <label><input type="checkbox" name="occupation"> Occupée</label>
        <button type="submit">Enregistrer</button>
    </form>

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
                <td>${t.idtable}</td>
                <td>${t.designation}</td>
                <td>
                    <c:choose>
                        <c:when test="${t.occupation}">Occupée</c:when>
                        <c:otherwise>Libre</c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <a href="${pageContext.request.contextPath}/tables?action=delete&idtable=${t.idtable}"
                       onclick="return confirm('Supprimer cette table ?');">Supprimer</a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>
