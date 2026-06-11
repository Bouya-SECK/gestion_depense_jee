<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des Catégories</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
</head>
<body class="bg-light">
<%@ include file="/WEB-INF/views/layouts/navbar.jsp" %>

<div class="container mt-4">

    <%-- En-tête de page --%>
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="fw-bold mb-1">Configuration des catégories</h2>
            <p class="text-muted mb-0">Gérez les étiquettes de classification de vos flux financiers.</p>
        </div>
        <a href="?action=nouveau" class="btn btn-success text-white fw-semibold px-3 py-2 rounded-3 shadow-sm">
            <i class="bi bi-plus-lg me-1"></i> Nouvelle catégorie
        </a>
    </div>

    <c:if test="${not empty erreur}">
        <div class="alert alert-danger rounded-3">${erreur}</div>
    </c:if>

    <%-- Table des données --%>
    <div class="card border-0 shadow-sm rounded-4 overflow-hidden">
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead class="table-light border-bottom">
                <tr>
                    <th class="py-3 ps-4" style="width: 15%">Identifiant</th>
                    <th class="py-3">Libellé de la catégorie</th>
                    <th class="py-3 text-end pe-4" style="width: 25%">Actions de gestion</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="c" items="${categories}">
                    <tr>
                        <td class="ps-4 text-muted font-monospace">#CAT-${c.id}</td>
                        <td>
                            <div class="d-flex align-items-center">
                                <span class="badge bg-secondary bg-opacity-10 text-secondary p-2 rounded-circle me-2">
                                    <i class="bi bi-bookmark-fill"></i>
                                </span>
                                <span class="fw-semibold text-dark">${c.nom}</span>
                            </div>
                        </td>
                        <td class="text-end pe-4">
                            <div class="btn-group">
                                <a href="?action=modifier&id=${c.id}" class="btn btn-outline-secondary btn-sm rounded-2 me-1" title="Modifier">
                                    <i class="bi bi-pencil"></i>
                                </a>
                                <a href="?action=supprimer&id=${c.id}"
                                   class="btn btn-outline-danger btn-sm rounded-2"
                                   onclick="return confirm('Attention ! Supprimer cette catégorie pourrait impacter les dépenses associées. Confirmer ?')"
                                   title="Supprimer">
                                    <i class="bi bi-trash"></i>
                                </a>
                            </div>
                        </td>
                    </tr>
                </c:forEach>

                <%-- État vide professionnel --%>
                <c:if test="${empty categories}">
                    <tr>
                        <td colspan="3" class="text-center py-5 text-muted">
                            <svg xmlns="http://www.w3.org/2000/svg" width="64" height="64" fill="currentColor" class="bi bi-tags text-muted opacity-25 mb-3" viewBox="0 0 16 16">
                                <path d="M3 2v4.586l7 7L14.586 9l-7-7H3zM2 1a1 1 0 0 0-1 1v4.586a1 1 0 0 0 .293.707l7 7a1 1 0 0 0 1.414 0l4.586-4.586a1 1 0 0 0 0-1.414l-7-7A1 1 0 0 0 6.586 1H2z"/>
                                <path d="M5.5 5.5a.5.5 0 1 1-1 0 .5.5 0 0 1 1 0z"/>
                            </svg>
                            <h5 class="fw-bold text-secondary">Aucune catégorie disponible</h5>
                            <p class="small text-muted mb-3">Vous devez configurer au moins une catégorie avant d'enregistrer des dépenses.</p>
                            <a href="?action=nouveau" class="btn btn-sm btn-outline-warning">Créer ma première catégorie</a>
                        </td>
                    </tr>
                </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>