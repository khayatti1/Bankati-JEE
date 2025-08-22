<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html xmlns:th="http://www.thymeleaf.org">
<head>
    <title>Mes demandes de crédit - Bankati</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <link href="https://cdn.datatables.net/1.11.5/css/dataTables.bootstrap5.min.css" rel="stylesheet">
    <style>
        body {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            background-color: #f8f9fa;
        }
        .content {
            flex: 1;
        }
        .table-container {
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
            padding: 25px;
            margin: 30px auto;
        }
        .badge-pending {
            background-color: #ffc107;
            color: #212529;
        }
        .badge-approved {
            background-color: #28a745;
        }
        .badge-rejected {
            background-color: #dc3545;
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

<div class="content">
    <div class="container">
        <div class="table-container">
            <h2 class="mb-4">
                <i class="bi bi-credit-card"></i> Mes demandes de crédit
            </h2>

            <div class="d-flex justify-content-between mb-4">
                <a href="${pageContext.request.contextPath}/client/new-request" class="btn btn-success">
                    <i class="bi bi-plus-lg"></i> Nouvelle demande
                </a>
            </div>

            <div class="table-responsive">
                <table id="requestsTable" class="table table-striped table-hover">
                    <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Montant (MAD)</th>
                        <th>Durée (mois)</th>
                        <th>Objectif</th>
                        <th>Statut</th>
                        <th>Date</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${requests}" var="request">
                        <tr>
                            <td>${request.id}</td>
                            <td>${request.amount}</td>
                            <td>${request.durationMonths}</td>
                            <td>${request.purpose}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${request.status == 'PENDING'}">
                                        <span class="badge badge-pending">En attente</span>
                                    </c:when>
                                    <c:when test="${request.status == 'APPROVED'}">
                                        <span class="badge badge-approved">Approuvé</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-rejected">Rejeté</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>${request.createdAt}</td>
                            <td>
                                <c:if test="${request.status == 'PENDING'}">
                                    <form action="${pageContext.request.contextPath}/client/delete-request" method="post" style="display: inline;">
                                        <input type="hidden" name="requestId" value="${request.id}">
                                        <button type="submit" class="btn btn-danger btn-sm">
                                            <i class="bi bi-trash"></i> Annuler
                                        </button>
                                    </form>
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../includes/footer.jsp" />

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.datatables.net/1.11.5/js/jquery.dataTables.min.js"></script>
<script src="https://cdn.datatables.net/1.11.5/js/dataTables.bootstrap5.min.js"></script>
<script>
    $(document).ready(function() {
        $('#requestsTable').DataTable({
            language: {
                url: '//cdn.datatables.net/plug-ins/1.11.5/i18n/fr-FR.json'
            }
        });
    });
</script>
</body>
</html>