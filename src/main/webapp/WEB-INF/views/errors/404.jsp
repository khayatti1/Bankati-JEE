<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Page non trouvée - Bankati</title>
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
    <h1 class="text-danger"><i class="bi bi-exclamation-octagon"></i> 404 - Page non trouvée</h1>
    <p class="lead">La page que vous recherchez n'existe pas ou a été déplacée.</p>
    <a href="${pageContext.request.contextPath}/login" class="btn btn-primary mt-3">
        <i class="bi bi-arrow-left"></i> Retour à la page d'accueil
    </a>
</div>
</body>
</html>