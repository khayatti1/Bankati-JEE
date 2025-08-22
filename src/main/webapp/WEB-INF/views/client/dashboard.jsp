<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html xmlns:th="http://www.thymeleaf.org">
<head>
    <title>Tableau de bord - Bankati</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        html, body {
            height: 100%;
            margin: 0;
            padding: 0;
            overflow: hidden;
        }
        body {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            background: linear-gradient(rgba(0,0,0,4%), rgba(0,0,0,4%)),
            url('${pageContext.request.contextPath}/static/images/uu.jpg') no-repeat center center fixed;
            background-size: cover;
            color: white;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .content-overlay {
            background-color: rgba(0, 0, 0, 0.7);
            flex: 1;
            padding: 2rem;
            overflow-y: auto;
        }

        .welcome-section {
            text-align: center;
            padding: 2rem 0;
            margin-bottom: 2rem;
        }

        .welcome-section h1 {
            font-size: 2.5rem;
            margin-bottom: 0.5rem;
        }

        .welcome-section .lead {
            font-size: 1.5rem;
            letter-spacing: 1px;
        }

        .action-card {
            background-color: rgba(255, 255, 255, 0.1);
            border-radius: 10px;
            padding: 1.5rem;
            height: 100%;
            transition: all 0.3s ease;
            backdrop-filter: blur(5px);
            border: 1px solid rgba(255,255,255,0.1);
            margin-bottom: 1rem;
        }

        .action-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.2);
        }

        .action-card h3 {
            color: white;
            font-size: 1.3rem;
            margin-bottom: 1rem;
            font-weight: 500;
        }

        .action-card p {
            color: rgba(255,255,255,0.7);
            margin-bottom: 1.5rem;
            font-size: 0.95rem;
        }

        .btn-action {
            background-color: rgba(78, 154, 241, 0.8);
            border: none;
            color: white;
            padding: 0.5rem 1.5rem;
            border-radius: 5px;
            transition: all 0.3s;
            width: 100%;
        }

        .btn-action:hover {
            background-color: rgba(78, 154, 241, 1);
            transform: translateY(-2px);
        }

        @media (max-width: 768px) {
            .content-overlay {
                padding: 1rem;
            }
            .welcome-section h1 {
                font-size: 2rem;
            }
            .welcome-section .lead {
                font-size: 1.2rem;
            }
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
        <div class="welcome-section">
            <h1>Bienvenue, <span>${user.fullName}</span></h1>
            <p class="lead">VOTRE PORTE MONNAIE ÉLECTRONIQUE SÉCURISÉE</p>
        </div>

        <div class="row">
            <div class="col-md-4">
                <div class="action-card">
                    <h3>Mon compte</h3>
                    <p>Consultez votre solde et vos informations de compte</p>
                    <a href="${pageContext.request.contextPath}/client/account" class="btn btn-action">
                        <i class="bi bi-wallet"></i> Accéder
                    </a>
                </div>
            </div>

            <div class="col-md-4">
                <div class="action-card">
                    <h3>Demandes de crédit</h3>
                    <p>Gérez vos demandes de crédit en cours</p>
                    <a href="${pageContext.request.contextPath}/client/credit-requests" class="btn btn-action">
                        <i class="bi bi-credit-card"></i> Voir les demandes
                    </a>
                </div>
            </div>

            <div class="col-md-4">
                <div class="action-card">
                    <h3>Nouvelle demande</h3>
                    <p>Soumettez une nouvelle demande de crédit</p>
                    <a href="${pageContext.request.contextPath}/client/new-request" class="btn btn-action">
                        <i class="bi bi-plus-circle"></i> Créer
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