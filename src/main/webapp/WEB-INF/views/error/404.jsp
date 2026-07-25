<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>404 — Page introuvable</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body { display:flex; align-items:center; justify-content:center; min-height:100vh; background:#f0f4f8; }
        .error-card { text-align:center; background:#fff; border-radius:20px; padding:60px 48px; box-shadow:0 4px 24px rgba(0,0,0,0.06); max-width:480px; }
        .error-code { font-size:5rem; font-weight:700; color:#1a3a4a; line-height:1; }
        .error-text { color:#64748b; margin:16px 0 28px; }
    </style>
</head>
<body>
    <div class="error-card">
        <div class="error-code">404</div>
        <h2>Page introuvable</h2>
        <p class="error-text">La page que vous cherchez n'existe pas ou a été déplacée.</p>
        <a href="${pageContext.request.contextPath}/" class="btn btn-primary">↩ Retour à l'accueil</a>
    </div>
</body>
</html>