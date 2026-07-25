<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Rapport &amp; Statistiques</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.0/chart.umd.min.js"></script>
</head>
<body>
<div class="container">
    <h1>Rapport &amp; Statistiques</h1>

    <h2>Recette totale accumulée</h2>
    <p style="font-size:24px; font-weight:bold; color:#b23b1f;">
        ${recetteTotale} Ariary
    </p>

    <h2>Recettes des 6 derniers mois</h2>
    <canvas id="recetteChart" height="100"></canvas>

    <h2>Top 10 des plats les plus vendus</h2>
    <table class="data-table">
        <thead>
        <tr>
            <th>#</th>
            <th>ID Plat</th>
            <th>Nom du plat</th>
            <th>Quantité totale vendue</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="item" items="${top10}" varStatus="status">
            <tr>
                <td>${status.count}</td>
                <td>${item[0]}</td>
                <td>${item[1]}</td>
                <td>${item[2]}</td>
            </tr>
        </c:forEach>
        <c:if test="${empty top10}">
            <tr><td colspan="4">Aucune vente enregistrée pour le moment.</td></tr>
        </c:if>
        </tbody>
    </table>
</div>

<script>
    const ctx = document.getElementById('recetteChart');
    new Chart(ctx, {
        type: 'bar',
        data: {
            labels: [${moisLabels}],
            datasets: [{
                label: 'Recette (Ariary)',
                data: [${moisValeurs}],
                backgroundColor: '#b23b1f'
            }]
        },
        options: {
            responsive: true,
            scales: {
                y: { beginAtZero: true }
            }
        }
    });
</script>
</body>
</html>
