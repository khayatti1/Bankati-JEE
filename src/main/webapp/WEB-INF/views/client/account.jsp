<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html xmlns:th="http://www.thymeleaf.org">
<head>
    <title>Mon compte - Bankati</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        body {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7));
            background-size: cover;
            color: white;
        }
        .account-card {
            background-color: rgba(255, 255, 255, 0.1);
            border-radius: 10px;
            padding: 2rem;
            backdrop-filter: blur(5px);
            border: 1px solid rgba(255,255,255,0.1);
            box-shadow: 0 0 20px rgba(0,0,0,0.2);
        }
        .converter-box {
            background-color: rgba(0, 0, 0, 0.3);
            border-radius: 10px;
            padding: 1.5rem;
            margin-top: 2rem;
        }
        .currency-input {
            background-color: rgba(255,255,255,0.1);
            color: white;
            border: 1px solid rgba(255,255,255,0.2);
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
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="account-card">
                    <h2 class="text-center mb-4">
                        <i class="bi bi-wallet"></i> Mon compte
                    </h2>

                    <div class="row text-center">
                        <div class="col-md-6 mb-4">
                            <h5>Numéro de compte</h5>
                            <p class="display-6">${account.accountNumber}</p>
                        </div>
                        <div class="col-md-6 mb-4">
                            <h5>Solde</h5>
                            <p class="display-6">${account.balance} ${account.currency}</p>
                        </div>
                    </div>

                    <div class="converter-box">
                        <h4 class="text-center mb-4">
                            <i class="bi bi-currency-exchange"></i> Convertisseur de devises
                        </h4>
                        <div class="row">
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Montant en MAD</label>
                                    <input type="number" class="form-control currency-input"
                                           value="${account.balance}" id="madAmount" readonly>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Euro (EUR)</label>
                                    <input type="number" class="form-control currency-input" id="eurAmount" readonly>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Dollar US (USD)</label>
                                    <input type="number" class="form-control currency-input" id="usdAmount" readonly>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../includes/footer.jsp" />

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const madAmount = parseFloat(document.getElementById('madAmount').value);
        document.getElementById('eurAmount').value = (madAmount * 0.09).toFixed(2);
        document.getElementById('usdAmount').value = (madAmount * 0.1).toFixed(2);
    });
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>