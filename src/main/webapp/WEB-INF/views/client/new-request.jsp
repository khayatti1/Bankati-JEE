<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html xmlns:th="http://www.thymeleaf.org">
<head>
    <title>Nouvelle demande - Bankati</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        body {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            background-color: #f8f9fa;
        }
        .form-container {
            max-width: 700px;
            margin: 30px auto;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
            background-color: white;
        }
        .form-header {
            border-bottom: 2px solid #0d6efd;
            padding-bottom: 15px;
            margin-bottom: 25px;
        }
        .btn-submit {
            background-color: #28a745;
            border-color: #28a745;
        }
        .btn-submit:hover {
            background-color: #218838;
            border-color: #1e7e34;
        }
        footer {
            margin-top: auto;
            background-color: #343a40;
            color: white;
            padding: 20px 0;
        }
    </style>
</head>
<body>
<jsp:include page="../includes/header.jsp" />

<div class="container my-4">
    <div class="form-container">
        <div class="form-header">
            <h2 class="text-primary">
                <i class="bi bi-credit-card"></i> Nouvelle demande de crédit
            </h2>
            <p class="text-muted">Remplissez le formulaire pour soumettre une demande de crédit</p>
        </div>

        <form action="${pageContext.request.contextPath}/client/new-request" method="post" class="mt-4">
            <div class="mb-3">
                <label for="amount" class="form-label">Montant (MAD)</label>
                <input type="number" class="form-control" id="amount" name="amount" min="1000" step="100" required>
            </div>
            <div class="mb-3">
                <label for="duration" class="form-label">Durée (mois)</label>
                <select class="form-control" id="duration" name="duration" required>
                    <option value="6">6 mois</option>
                    <option value="12">12 mois</option>
                    <option value="24">24 mois</option>
                    <option value="36">36 mois</option>
                </select>
            </div>
            <div class="mb-3">
                <label for="purpose" class="form-label">Objectif</label>
                <textarea class="form-control" id="purpose" name="purpose" rows="3" required></textarea>
            </div>
            <div class="d-flex justify-content-between">
                <a href="${pageContext.request.contextPath}/client/credit-requests" class="btn btn-secondary">
                    <i class="bi bi-arrow-left"></i> Retour
                </a>
                <button type="submit" class="btn btn-submit">
                    <i class="bi bi-send"></i> Soumettre
                </button>
            </div>
        </form>
    </div>
</div>

<jsp:include page="../includes/footer.jsp" />
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>