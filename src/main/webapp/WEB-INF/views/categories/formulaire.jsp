<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title><c:choose><c:when test="${not empty categorie}">Modifier</c:when><c:otherwise>Ajouter</c:otherwise></c:choose> une catégorie</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
</head>
<body class="bg-light">
<%@ include file="/WEB-INF/views/layouts/navbar.jsp" %>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card border-0 shadow-sm rounded-4">
                <div class="card-body p-4">

                    <%-- En-tête de la carte --%>
                    <div class="d-flex align-items-center mb-4">
                        <div class="p-3 bg-warning bg-opacity-10 rounded-3 text-warning me-3">
                            <i class="bi bi-tag-fill fs-3"></i>
                        </div>
                        <div>
                            <h4 class="fw-bold mb-0">
                                <c:choose>
                                    <c:when test="${not empty categorie}">Modifier la catégorie</c:when>
                                    <c:otherwise>Créer une catégorie</c:otherwise>
                                </c:choose>
                            </h4>
                            <p class="text-muted small mb-0">Organisez vos lignes de dépenses pour des rapports précis.</p>
                        </div>
                    </div>

                    <c:if test="${not empty erreur}">
                        <div class="alert alert-danger d-flex align-items-center rounded-3" role="alert">
                            <i class="bi bi-exclamation-triangle-fill me-2"></i>
                            <div>${erreur}</div>
                        </div>
                    </c:if>

                    <form method="post" action="${pageContext.request.contextPath}/categories">
                        <c:choose>
                            <c:when test="${not empty categorie}">
                                <input type="hidden" name="action" value="modifier">
                                <input type="hidden" name="id" value="${categorie.id}">
                            </c:when>
                            <c:otherwise>
                                <input type="hidden" name="action" value="ajouter">
                            </c:otherwise>
                        </c:choose>

                        <div class="mb-4">
                            <label for="nom" class="form-label fw-semibold">Nom de la catégorie</label>
                            <input type="text" id="nom" name="nom"
                                   class="form-control form-control-lg rounded-3"
                                   placeholder="Ex: Alimentation, Transport, Loyer..."
                                   value="${categorie.nom}" required>
                            <div class="form-text text-muted">
                                Choisissez un nom court et explicite (max 30 caractères).
                            </div>
                        </div>

                        <div class="d-flex gap-2 justify-content-end">
                            <a href="${pageContext.request.contextPath}/categories" class="btn btn-light px-4 rounded-3">
                                Annuler
                            </a>
                            <button type="submit" class="btn btn-dark px-4 rounded-3">
                                <i class="bi bi-check-circle me-1"></i> Enregistrer
                            </button>
                        </div>
                    </form>

                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>