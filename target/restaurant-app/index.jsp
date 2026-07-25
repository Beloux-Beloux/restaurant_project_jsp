<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion Restaurant</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <h1>Gestion d'un Restaurant</h1>
    <ul class="menu-list">
        <li><a href="${pageContext.request.contextPath}/tables">Gestion des Tables</a></li>
        <li><a href="${pageContext.request.contextPath}/menu">Gestion du Menu</a></li>
        <li><a href="${pageContext.request.contextPath}/commandes">Gestion des Commandes</a></li>
        <li><a href="${pageContext.request.contextPath}/reservations">Gestion des Réservations</a></li>
        <li><a href="${pageContext.request.contextPath}/rapport">Rapport &amp; Statistiques</a></li>
    </ul>
</div>
</body>
</html>
