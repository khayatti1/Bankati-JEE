<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Accès refusé - Bankati</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
            background-color: #f8f9fa;
        }
        .error-container {
            text-align: center;
            max-width: 600px;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
            background-color: white;
        }
    </style>
</head>
<body>
<div class="error-container">
    <h1 class="text-danger"><i class="bi bi-shield-lock"></i> 403 - Accès refusé</h1>
    <p class="lead">Vous n'avez pas les autorisations nécessaires pour accéder à cette page.</p>
    <a href="${pageContext.request.contextPath}/login" class="btn btn-primary mt-3">
        <i class="bi bi-arrow-left"></i> Retour à la page de connexion
    </a>
</div>
</body>
</html>