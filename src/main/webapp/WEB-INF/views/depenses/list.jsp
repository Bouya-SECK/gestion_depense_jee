<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Historique des dépenses</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
</head>
<body class="bg-light">
<%@ include file="/WEB-INF/views/layouts/navbar.jsp" %>

<div class="container mt-4">

    <%-- En-tête --%>
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="fw-bold mb-1">Grand livre des transactions</h2>
            <p class="text-muted mb-0">
                Historique complet de vos dépenses individuelles
                triées par ordre chronologique.
            </p>
        </div>
        <a href="?action=nouveau"
           class="btn btn-success text-white fw-semibold px-3 py-2 rounded-3 shadow-sm">
            <i class="bi bi-plus-lg me-1"></i> Ajouter un flux
        </a>
    </div>

    <c:if test="${not empty erreur}">
        <div class="alert alert-danger rounded-3">${erreur}</div>
    </c:if>

    <%-- FILTRE PAR CATEGORIE ET PAR MOIS --%>
    <div class="card border-0 shadow-sm rounded-4 mb-3 p-3">
        <form method="get" action="${pageContext.request.contextPath}/depenses"
              class="d-flex align-items-center gap-3 flex-wrap">
            <input type="hidden" name="action" value="liste">

            <%-- Filtre catégorie --%>
            <div class="d-flex align-items-center gap-2">
                <i class="bi bi-funnel text-muted"></i>
                <label class="form-label mb-0 text-muted small fw-semibold text-nowrap">Catégorie :</label>
                <select name="categorie" class="form-select form-select-sm rounded-3"
                        style="max-width:180px;"
                        onchange="this.form.submit()">
                    <option value="">— Toutes —</option>
                    <c:forEach var="c" items="${categories}">
                        <option value="${c.nom}"
                            ${categorieFiltre == c.nom ? 'selected' : ''}>
                                ${c.nom}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <%-- Filtre Mois --%>
            <div class="d-flex align-items-center gap-2">
                <i class="bi bi-calendar-month text-muted"></i>
                <label class="form-label mb-0 text-muted small fw-semibold text-nowrap">Mois :</label>
                <select name="mois" class="form-select form-select-sm rounded-3"
                        style="max-width:150px;"
                        onchange="this.form.submit()">
                    <option value="">— Tous les mois —</option>
                    <option value="1" ${moisFiltre == '1' ? 'selected' : ''}>Janvier</option>
                    <option value="2" ${moisFiltre == '2' ? 'selected' : ''}>Février</option>
                    <option value="3" ${moisFiltre == '3' ? 'selected' : ''}>Mars</option>
                    <option value="4" ${moisFiltre == '4' ? 'selected' : ''}>Avril</option>
                    <option value="5" ${moisFiltre == '5' ? 'selected' : ''}>Mai</option>
                    <option value="6" ${moisFiltre == '6' ? 'selected' : ''}>Juin</option>
                    <option value="7" ${moisFiltre == '7' ? 'selected' : ''}>Juillet</option>
                    <option value="8" ${moisFiltre == '8' ? 'selected' : ''}>Août</option>
                    <option value="9" ${moisFiltre == '9' ? 'selected' : ''}>Septembre</option>
                    <option value="10" ${moisFiltre == '10' ? 'selected' : ''}>Octobre</option>
                    <option value="11" ${moisFiltre == '11' ? 'selected' : ''}>Novembre</option>
                    <option value="12" ${moisFiltre == '12' ? 'selected' : ''}>Décembre</option>
                </select>
            </div>

            <%-- Résumé du filtre actif --%>
            <c:if test="${not empty categorieFiltre}">
                <span class="badge bg-warning text-dark px-3 py-2 rounded-pill">
                    <i class="bi bi-tag me-1"></i>${categorieFiltre}
                    <a href="?action=liste&mois=${moisFiltre}"
                       class="text-dark ms-2 text-decoration-none fw-bold">✕</a>
                </span>
            </c:if>

            <span class="text-muted small ms-auto">
                <i class="bi bi-receipt me-1"></i>
                <strong>${total}</strong> transaction(s)
            </span>
        </form>
    </div>

    <%-- Table des transactions --%>
    <div class="card border-0 shadow-sm rounded-4 overflow-hidden">
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead class="table-light border-bottom">
                <tr>
                    <th class="py-3 ps-4">Date de valeur</th>
                    <th class="py-3">Motif / Description</th>
                    <th class="py-3">Catégorie</th>
                    <th class="py-3">Établissement</th>
                    <th class="py-3">Règlement</th>
                    <th class="py-3 text-end">Montant débité</th>
                    <th class="py-3 text-end pe-4">Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="d" items="${depenses}">
                    <tr>
                        <td class="ps-4 text-muted small">
                            <i class="bi bi-calendar3 me-1"></i>${d.date}
                        </td>
                        <td class="fw-semibold text-dark">${d.description}</td>
                        <td>
                                <span class="badge rounded-pill bg-dark bg-opacity-10
                                             text-dark border border-dark
                                             border-opacity-10 px-2 py-1">
                                        ${d.categorie.nom}
                                </span>
                        </td>
                        <td class="text-secondary small">
                            <c:choose>
                                <c:when test="${not empty d.lieu}">
                                    <i class="bi bi-geo-alt me-1"></i>${d.lieu}
                                </c:when>
                                <c:otherwise>
                                    <span class="text-muted opacity-50">-</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${d.moyenPaiement == 'Carte'}">
                                        <span class="badge bg-primary bg-opacity-10 text-primary">
                                            <i class="bi bi-credit-card-2-front me-1"></i>Carte
                                        </span>
                                </c:when>
                                <c:when test="${d.moyenPaiement == 'Mobile Money'}">
                                        <span class="badge bg-warning bg-opacity-10
                                                     text-warning border border-warning
                                                     border-opacity-20">
                                            <i class="bi bi-phone me-1"></i>Mobile Money
                                        </span>
                                </c:when>
                                <c:when test="${d.moyenPaiement == 'Espèces'}">
                                        <span class="badge bg-success bg-opacity-10 text-success">
                                            <i class="bi bi-cash me-1"></i>Espèces
                                        </span>
                                </c:when>
                                <c:when test="${d.moyenPaiement == 'Virement'}">
                                        <span class="badge bg-info bg-opacity-10 text-info">
                                            <i class="bi bi-bank me-1"></i>Virement
                                        </span>
                                </c:when>
                                <c:otherwise>
                                    <span class="text-muted opacity-50">-</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td class="text-end fw-bold text-danger">
                            -<fmt:formatNumber value="${d.montant}" pattern="#,##0.00"/>
                            <small class="text-muted fw-normal">
                                    ${sessionScope.utilisateur.devise}
                            </small>
                        </td>
                        <td class="text-end pe-4">
                            <div class="btn-group">
                                <a href="?action=modifier&id=${d.id}"
                                   class="btn btn-outline-secondary btn-sm rounded-2 me-1">
                                    <i class="bi bi-pencil"></i>
                                </a>
                                <a href="?action=supprimer&id=${d.id}"
                                   class="btn btn-outline-danger btn-sm rounded-2"
                                   onclick="return confirm('Voulez-vous définitivement supprimer cette transaction ?')">
                                    <i class="bi bi-trash"></i>
                                </a>
                            </div>
                        </td>
                    </tr>
                </c:forEach>

                <c:if test="${empty depenses}">
                    <tr>
                        <td colspan="7" class="text-center py-5 text-muted">
                            <i class="bi bi-receipt-cutoff fs-2 opacity-25 d-block mb-2"></i>
                            <h6 class="fw-bold">Aucune transaction comptabilisée</h6>
                            <p class="small text-muted mb-0">
                                Vos rapports financiers s'afficheront ici
                                dès votre première saisie.
                            </p>
                        </td>
                    </tr>
                </c:if>
                </tbody>
            </table>
        </div>

        <%-- PAGINATION --%>
        <c:if test="${totalPages > 1}">
            <div class="card-footer bg-white border-0 py-3 px-4">
                <div class="d-flex justify-content-between align-items-center">

                        <%-- Info pages --%>
                    <span class="text-muted small">
                        Page <strong>${page}</strong> sur <strong>${totalPages}</strong>
                    </span>

                        <%-- Boutons pagination --%>
                    <nav>
                        <ul class="pagination pagination-sm mb-0">

                                <%-- Précédent --%>
                            <li class="page-item ${page <= 1 ? 'disabled' : ''}">
                                <a class="page-link rounded-3 me-1"
                                   href="?action=liste&page=${page - 1}&categorie=${categorieFiltre}&mois=${moisFiltre}">
                                    <i class="bi bi-chevron-left"></i>
                                </a>
                            </li>

                                <%-- Numéros de pages --%>
                            <c:forEach begin="1" end="${totalPages}" var="i">
                                <li class="page-item ${i == page ? 'active' : ''}">
                                    <a class="page-link rounded-3 me-1"
                                       href="?action=liste&page=${i}&categorie=${categorieFiltre}&mois=${moisFiltre}"
                                       style="${i == page ? 'background:#E04F00;border-color:#E04F00;' : ''}">
                                            ${i}
                                    </a>
                                </li>
                            </c:forEach>

                                <%-- Suivant --%>
                            <li class="page-item ${page >= totalPages ? 'disabled' : ''}">
                                <a class="page-link rounded-3"
                                   href="?action=liste&page=${page + 1}&categorie=${categorieFiltre}&mois=${moisFiltre}">
                                    <i class="bi bi-chevron-right"></i>
                                </a>
                            </li>

                        </ul>
                    </nav>
                </div>
            </div>
        </c:if>

    </div>

    <div class="mb-5"></div>
</div>

</div><%-- Ferme .main-content --%>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>