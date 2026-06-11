<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Tableau de bord - Console Analytique</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        .card-stat {
            transition: all 0.25s ease-in-out;
            border-width: 1px !important;
        }
        .card-stat:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.06) !important;
        }

        /* 🎨 Couleurs personnalisées basées sur la palette Chart.js */
        .badge-loyer { background-color: rgba(255, 159, 28, 0.1) !important; color: #ff9f1c !important; border-color: rgba(255, 159, 28, 0.2) !important; }
        .badge-divertissement { background-color: rgba(46, 196, 182, 0.1) !important; color: #2ec4b6 !important; border-color: rgba(46, 196, 182, 0.2) !important; }
        .badge-nourriture { background-color: rgba(231, 29, 54, 0.1) !important; color: #e71d36 !important; border-color: rgba(231, 29, 54, 0.2) !important; }
        .badge-transport { background-color: rgba(1, 22, 39, 0.1) !important; color: #011627 !important; border-color: rgba(1, 22, 39, 0.2) !important; }
        .badge-default { background-color: rgba(108, 117, 125, 0.1) !important; color: #6c757d !important; border-color: rgba(108, 117, 125, 0.2) !important; }
    </style>
</head>
<body class="bg-light">

<%@ include file="/WEB-INF/views/layouts/navbar.jsp" %>

<div class="container-fluid py-4 px-4">

    <%-- Section Titre d'Accueil --%>
    <div class="d-flex justify-content-between align-items-center mb-4 bg-white p-4 rounded-4 shadow-sm border-0">
        <div>
            <h2 class="fw-bold text-dark mb-1">
                Content de vous revoir, <span class="text-warning">${sessionScope.utilisateur.nom}</span>
            </h2>
            <p class="text-muted mb-0 small">Console de suivi consolidé de vos flux financiers personnels.</p>
        </div>
        <div class="text-end">
            <span class="badge bg-dark px-3 py-2 fs-6 rounded-3">
                <i class="bi bi-wallet2 me-2 text-warning"></i>Devise pivot : ${sessionScope.utilisateur.devise}
            </span>
        </div>
    </div>

    <%-- Indicateurs Clés de Performance --%>
    <div class="row g-3 mb-4">
        <div class="col-md-4">
            <div class="card card-stat border-danger border-opacity-50 shadow-sm h-100 rounded-4">
                <div class="card-body d-flex justify-content-between align-items-center p-4">
                    <div>
                        <p class="text-muted text-uppercase fw-bold mb-1 small" style="letter-spacing: 0.5px;">Volume Global Débité</p>
                        <h3 class="fw-bold text-dark mb-0">
                            <fmt:formatNumber value="${total}" pattern="#,##0.00"/>
                            <span class="fs-6 text-muted fw-normal">${sessionScope.utilisateur.devise}</span>
                        </h3>
                    </div>
                    <div class="rounded-3 p-3 bg-danger bg-opacity-10 text-danger">
                        <i class="bi bi-graph-down-arrow fs-3"></i>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card card-stat border-success border-opacity-50 shadow-sm h-100 rounded-4">
                <div class="card-body d-flex justify-content-between align-items-center p-4">
                    <div>
                        <p class="text-muted text-uppercase fw-bold mb-1 small" style="letter-spacing: 0.5px;">Lignes d'écritures</p>
                        <h3 class="fw-bold text-dark mb-0">${depenses.size()} <span class="fs-6 text-muted fw-normal">transactions</span></h3>
                    </div>
                    <div class="rounded-3 p-3 bg-success bg-opacity-10 text-success">
                        <i class="bi bi-card-checklist fs-3"></i>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card card-stat border-warning border-opacity-75 shadow-sm h-100 rounded-4">
                <div class="card-body d-flex justify-content-between align-items-center p-4">
                    <div>
                        <p class="text-muted text-uppercase fw-bold mb-1 small" style="letter-spacing: 0.5px;">Segments de dépenses</p>
                        <h3 class="fw-bold text-dark mb-0">${categories.size()} <span class="fs-6 text-muted fw-normal">actifs</span></h3>
                    </div>
                    <div class="rounded-3 p-3 bg-warning bg-opacity-10 text-warning">
                        <i class="bi bi-tags-fill fs-3"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <%-- Graphique sectoriel & Liste chronologique --%>
    <div class="row g-3 mb-4">

        <%-- Répartition analytique --%>
        <div class="col-md-5">
            <div class="card border-0 shadow-sm rounded-4 h-100">
                <div class="card-header bg-white border-0 py-3 px-4 border-bottom">
                    <h6 class="fw-bold mb-0 text-dark">
                        <i class="bi bi-pie-chart-fill text-warning me-2"></i>Répartition analytique des coûts
                    </h6>
                </div>
                <div class="card-body d-flex justify-content-center align-items-center p-4" style="height: 300px; min-height: 300px;">
                    <c:choose>
                        <c:when test="${empty categoriesTotaux}">
                            <div class="text-center text-muted">
                                <i class="bi bi-pie-chart opacity-20 fs-1 d-block mb-2"></i>
                                <span class="small">Aucune donnée de graphique disponible.</span>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <canvas id="categoriesChart"></canvas>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>

        <%-- Dernières transactions --%>
        <div class="col-md-7">
            <div class="card border-0 shadow-sm rounded-4 h-100">
                <div class="card-header bg-white border-0 py-3 px-4 border-bottom d-flex justify-content-between align-items-center">
                    <h6 class="fw-bold mb-0 text-dark">
                        <i class="bi bi-lightning-charge-fill text-warning me-2"></i>Flux de caisse récents
                    </h6>
                    <a href="${pageContext.request.contextPath}/depenses?action=nouveau" class="btn btn-sm btn-dark rounded-3 px-3">
                        <i class="bi bi-plus-lg"></i> Enregistrer
                    </a>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0">
                            <thead class="table-light">
                            <tr>
                                <th class="ps-4 py-2.5 text-muted small">Date</th>
                                <th class="py-2.5 text-muted small">Motif</th>
                                <th class="py-2.5 text-muted small">Catégorie</th>
                                <th class="text-end pe-4 py-2.5 text-muted small">Montant</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="d" items="${depenses}" end="4">
                                <tr>
                                    <td class="ps-4 text-muted small">${d.date}</td>
                                    <td class="fw-semibold text-dark">${d.description}</td>
                                    <td>
                                            <%-- Coloration dynamique du badge selon la catégorie --%>
                                        <c:choose>
                                            <c:when test="${d.categorie.nom eq 'Loyer'}">
                                                <span class="badge rounded-pill badge-loyer border">${d.categorie.nom}</span>
                                            </c:when>
                                            <c:when test="${d.categorie.nom eq 'Divertissement'}">
                                                <span class="badge rounded-pill badge-divertissement border">${d.categorie.nom}</span>
                                            </c:when>
                                            <c:when test="${d.categorie.nom eq 'Nourriture'}">
                                                <span class="badge rounded-pill badge-nourriture border">${d.categorie.nom}</span>
                                            </c:when>
                                            <c:when test="${d.categorie.nom eq 'Transport'}">
                                                <span class="badge rounded-pill badge-transport border">${d.categorie.nom}</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge rounded-pill badge-default border">${d.categorie.nom}</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-end pe-4 fw-bold text-danger">
                                        -<fmt:formatNumber value="${d.montant}" pattern="#,##0.00"/>
                                        <small class="text-muted fw-normal">${sessionScope.utilisateur.devise}</small>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty depenses}">
                                <tr>
                                    <td colspan="4" class="text-center py-5 text-muted">
                                        <i class="bi bi-journal-x fs-3 d-block mb-2 text-muted opacity-25"></i>
                                        Aucune écriture comptable passée ce mois-ci.
                                    </td>
                                </tr>
                            </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
                <div class="card-footer bg-white border-0 py-3 px-4 border-top">
                    <a href="${pageContext.request.contextPath}/depenses" class="btn btn-outline-secondary btn-sm rounded-3">
                        <i class="bi bi-arrow-right-short me-1"></i>Ouvrir l'historique complet
                    </a>
                </div>
            </div>
        </div>
    </div>

    <%-- Palette des Actions de Raccourci --%>
    <div class="row">
        <div class="col-12">
            <div class="card border-0 shadow-sm rounded-4">
                <div class="card-body p-4">
                    <h6 class="fw-bold mb-3 text-dark">
                        <i class="bi bi-grid-1x2-fill text-warning me-2"></i>Tableau des commandes rapides
                    </h6>
                    <div class="d-flex gap-2 flex-wrap">
                        <a href="${pageContext.request.contextPath}/depenses?action=nouveau" class="btn btn-warning text-white px-4 py-2 rounded-3 fw-semibold">
                            <i class="bi bi-plus-circle me-2"></i>Nouvelle dépense
                        </a>
                        <a href="${pageContext.request.contextPath}/categories?action=nouveau" class="btn btn-outline-warning px-4 py-2 rounded-3 fw-semibold">
                            <i class="bi bi-tag me-2"></i>Nouvelle catégorie
                        </a>
                        <a href="${pageContext.request.contextPath}/categories" class="btn btn-outline-secondary px-4 py-2 rounded-3">
                            <i class="bi bi-folder2-open me-2"></i>Gérer les structures
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    document.addEventListener("DOMContentLoaded", function () {
        const ctx = document.getElementById('categoriesChart');
        if (!ctx) return;

        const labels = [];
        const data   = [];

        <c:forEach var="entry" items="${categoriesTotaux}">
        labels.push("${entry.key}");
        data.push(parseFloat("${entry.value}"));
        </c:forEach>

        if (labels.length === 0) {
            labels.push("Aucune dépense");
            data.push(1);
        }

        new Chart(ctx.getContext('2d'), {
            type: 'doughnut',
            data: {
                labels: labels,
                datasets: [{
                    data: data,
                    backgroundColor: [
                        '#ff9f1c', '#2ec4b6', '#e71d36',
                        '#011627', '#4361ee', '#7209b7', '#f72585'
                    ],
                    borderWidth: 2,
                    borderColor: '#ffffff'
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                cutout: '70%',
                plugins: {
                    legend: {
                        position: 'right',
                        labels: {
                            boxWidth: 12,
                            font: { family: 'Segoe UI', size: 12 },
                            padding: 12
                        }
                    }
                }
            }
        });
    });
</script>
</body>
</html>