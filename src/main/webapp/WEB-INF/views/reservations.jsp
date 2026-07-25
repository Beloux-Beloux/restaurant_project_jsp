<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des Réservations</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <h1>Gestion des Réservations</h1>

    <c:if test="${not empty erreur}">
        <p style="color:red; font-weight:bold;">${erreur}</p>
    </c:if>

    <p style="color:#666;">
        Chaque réservation bloque la table pendant <strong>2 heures</strong> à partir de l'heure choisie.
    </p>

    <form action="${pageContext.request.contextPath}/reservations" method="post" class="form-inline">
        <input type="text" name="idreserv" placeholder="ID Réservation" required>
        <input type="text" name="nomcli" placeholder="Nom du client" required>
        <select name="idtable" required>
            <option value="">-- Choisir une table --</option>
            <c:forEach var="t" items="${tables}">
                <option value="${t.idtable}">${t.idtable} - ${t.designation}</option>
            </c:forEach>
        </select>
        <input type="datetime-local" name="dateReserve" required>
        <button type="submit">Réserver</button>
    </form>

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
                <td>${r.idreserv}</td>
                <td>${r.nomcli}</td>
                <td>${r.idtable}</td>
                <td>${r.dateReserveAffichage}</td>
                <td>${r.dateDeReservAffichage}</td>
                <td>
                    <a href="${pageContext.request.contextPath}/reservations?action=delete&idreserv=${r.idreserv}"
                       onclick="return confirm('Annuler cette réservation ?');">Annuler</a>
                </td>
            </tr>
        </c:forEach>
        <c:if test="${empty reservations}">
            <tr><td colspan="6">Aucune réservation.</td></tr>
        </c:if>
        </tbody>
    </table>
</div>
</body>
</html>
