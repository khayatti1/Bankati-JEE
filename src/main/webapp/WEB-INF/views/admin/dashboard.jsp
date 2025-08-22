<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html xmlns:th="http://www.thymeleaf.org">
<head>
    <title>Tableau de bord Admin - Bankati</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        body {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            background: linear-gradient(rgba(0,0,0,4%), rgba(0,0,0,4%)),
            url('${pageContext.request.contextPath}/static/images/nn.webp') no-repeat center center fixed;
            background-size: cover;
            color: white;
        }
        .stat-card {
            background-color: rgba(255, 255, 255, 0.1);
            border-radius: 10px;
            padding: 1.5rem;
            height: 100%;
            text-align: center;
            backdrop-filter: blur(5px);
            border: 1px solid rgba(255,255,255,0.1);
            transition: all 0.3s ease;
            margin-bottom: 1rem;
        }
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.2);
        }
        .stat-icon {
            font-size: 2.5rem;
            margin-bottom: 1rem;
            color: #4e9af1;
        }
        .stat-value {
            font-size: 2rem;
            font-weight: 600;
            margin: 0.5rem 0;
        }
        .content-overlay {
            background-color: rgba(0, 0, 0, 0.7);
            flex: 1;
            padding: 2rem;
            overflow-y: auto;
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

<div class="content-overlay">
    <div class="container">
        <div class="text-center mb-5">
            <h1><i class="bi bi-speedometer2"></i> Tableau de bord Administrateur</h1>
            <p class="lead">Gestion complète du système bancaire</p>
        </div>

        <div class="row">
            <div class="col-md-4">
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="bi bi-people"></i>
                    </div>
                    <div class="stat-value">${clientCount}</div>
                    <p>Clients enregistrés</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="bi bi-credit-card"></i>
                    </div>
                    <div class="stat-value">${pendingRequests}</div>
                    <p>Demandes en attente</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="bi bi-cash-coin"></i>
                    </div>
                    <div class="stat-value">
                        <div class="stat-number">${totalCredits} MAD</div>
                    </div>
                    <p>Crédits accordés</p>
                </div>
            </div>
        </div>

        <div class="row mt-4">
            <div class="col-md-6">
                <div class="stat-card">
                    <h3><i class="bi bi-people"></i> Gestion des clients</h3>
                    <p>Gérez les comptes clients et leurs informations</p>
                    <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-primary w-100">
                        <i class="bi bi-arrow-right"></i> Accéder
                    </a>
                </div>
            </div>
            <div class="col-md-6">
                <div class="stat-card">
                    <h3><i class="bi bi-credit-card"></i> Demandes de crédit</h3>
                    <p>Approuvez ou rejetez les demandes de crédit</p>
                    <a href="${pageContext.request.contextPath}/admin/credit-requests" class="btn btn-primary w-100">
                        <i class="bi bi-arrow-right"></i> Accéder
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../includes/footer.jsp" />
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>