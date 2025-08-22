<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <!-- Logo avec redirection dynamique -->
        <a class="navbar-brand" href="
            <c:choose>
                <c:when test="${user.role == 'ADMIN'}">
                    ${pageContext.request.contextPath}/admin/dashboard
                </c:when>
                <c:when test="${user.role == 'CLIENT'}">
                    ${pageContext.request.contextPath}/client/dashboard
                </c:when>
                <c:otherwise>
                    ${pageContext.request.contextPath}/login
                </c:otherwise>
            </c:choose>
        ">
            <i class="bi bi-bank me-2"></i>Bankati
        </a>

        <!-- Bouton menu mobile -->
        <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- Contenu du menu -->
        <div class="collapse navbar-collapse" id="navbarNav">
            <!-- Partie gauche -->
            <ul class="navbar-nav me-auto">
                <c:if test="${user.role == 'ADMIN'}">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard">
                            <i class="bi bi-speedometer2 me-1"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/users">
                            <i class="bi bi-people me-1"></i>Clients
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/credit-requests">
                            <i class="bi bi-credit-card me-1"></i>Demandes
                        </a>
                    </li>
                </c:if>

                <c:if test="${user.role == 'CLIENT'}">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/client/account">
                            <i class="bi bi-wallet me-1"></i>Mon compte
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/client/credit-requests">
                            <i class="bi bi-files me-1"></i>Mes demandes
                        </a>
                    </li>
                </c:if>
            </ul>

            <!-- Partie droite (Utilisateur + Déconnexion) -->
            <ul class="navbar-nav">
                <li class="nav-item d-flex align-items-center gap-2">
                    <!-- Nom utilisateur -->
                    <span class="navbar-text text-light">
                        <i class="bi bi-person-circle me-1"></i>${user.fullName}
                    </span>

                    <!-- Séparateur vertical -->
                    <div class="vr text-light opacity-75"></div>

                    <!-- Bouton Déconnexion -->
                    <a class="nav-link py-0"
                       href="${pageContext.request.contextPath}/logout"
                       style="padding-top: 2px !important;">
                        <i class="bi bi-box-arrow-right me-1"></i>Déconnexion
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>