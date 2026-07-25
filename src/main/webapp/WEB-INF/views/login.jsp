<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion — Restaurant</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            background: linear-gradient(135deg, #1a3a4a 0%, #0f2a38 50%, #1a3a4a 100%);
            margin: 0;
        }
        .login-card {
            background: #fff;
            border-radius: 20px;
            padding: 48px 40px;
            width: 420px;
            max-width: 90vw;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            animation: fadeIn 0.5s ease;
        }
        .login-logo {
            text-align: center;
            margin-bottom: 36px;
        }
        .login-logo .logo-icon {
            width: 64px;
            height: 64px;
            background: #d4a843;
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            font-weight: 700;
            color: #1a3a4a;
            margin: 0 auto 16px;
        }
        .login-logo h1 {
            font-size: 1.5rem;
            color: #1a3a4a;
            margin: 0;
        }
        .login-logo p {
            color: #64748b;
            font-size: 0.85rem;
            margin-top: 6px;
        }
        .login-card .form-group {
            margin-bottom: 20px;
        }
        .login-card .btn {
            width: 100%;
            padding: 12px;
            font-size: 1rem;
            margin-top: 8px;
        }
    </style>
</head>
<body>
    <div class="login-card">
        <div class="login-logo">
            <div class="logo-icon">R</div>
            <h1>Restaurant</h1>
            <p>Système de gestion — Connexion</p>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-error">⚠️ <c:out value="${error}" /></div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="form-group">
                <label for="username">Identifiant</label>
                <input type="text" id="username" name="username" placeholder="admin" required autofocus>
            </div>
            <div class="form-group">
                <label for="password">Mot de passe</label>
                <input type="password" id="password" name="password" placeholder="••••••••" required>
            </div>
            <button type="submit" class="btn btn-primary">Se connecter</button>
        </form>

        <p style="text-align:center;color:#94a3b8;font-size:0.75rem;margin-top:24px;">
            Identifiants par défaut : admin / admin123
        </p>
    </div>
</body>
</html>