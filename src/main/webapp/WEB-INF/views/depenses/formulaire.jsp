<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title><c:choose><c:when test="${not empty depense}">Modifier</c:when><c:otherwise>Ajouter</c:otherwise></c:choose> une dépense</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
</head>
<body class="bg-light">
<%@ include file="/WEB-INF/views/layouts/navbar.jsp" %>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card border-0 shadow-sm rounded-4">
                <div class="card-body p-4">

                    <%-- En-tête --%>
                    <div class="d-flex align-items-center mb-4">
                        <div class="p-3 bg-danger bg-opacity-10 rounded-3 text-danger me-3">
                            <i class="bi bi-calculator fs-3"></i>
                        </div>
                        <div>
                            <h4 class="fw-bold mb-0">
                                <c:choose><c:when test="${not empty depense}">Modifier la transaction</c:when><c:otherwise>Enregistrer un nouveau flux</c:otherwise></c:choose>
                            </h4>
                            <p class="text-muted small mb-0">Saisissez les détails de votre dépense pour impacter vos statistiques en temps réel.</p>
                        </div>
                    </div>

                    <c:if test="${not empty erreur}">
                        <div class="alert alert-danger rounded-3">${erreur}</div>
                    </c:if>

                    <form method="post" action="${pageContext.request.contextPath}/depenses">
                        <c:choose>
                            <c:when test="${not empty depense}">
                                <input type="hidden" name="action" value="modifier">
                                <input type="hidden" name="id" value="${depense.id}">
                            </c:when>
                            <c:otherwise>
                                <input type="hidden" name="action" value="ajouter">
                            </c:otherwise>
                        </c:choose>

                        <div class="row g-3">
                            <%-- Colonne Gauche --%>
                            <div class="col-md-6">
                                <div class="mb-3">
                                    <label for="montant" class="form-label fw-semibold">Montant attendu (${sessionScope.utilisateur.devise})</label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light"><i class="bi bi-cash-coin"></i></span>
                                        <input type="number" id="montant" name="montant" class="form-control" value="${depense.montant}" step="0.01" min="0.01" placeholder="0.00" required>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label for="date" class="form-label fw-semibold">Date d'opération</label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light"><i class="bi bi-calendar-event"></i></span>
                                        <input type="date" id="date" name="date" class="form-control" value="${depense.date}" required>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label for="categorieId" class="form-label fw-semibold">Classification / Catégorie</label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light"><i class="bi bi-tag"></i></span>
                                        <select id="categorieId" name="categorieId" class="form-select" required>
                                            <option value="">-- Sélectionner --</option>
                                            <c:forEach var="c" items="${categories}">
                                                <option value="${c.id}" ${not empty depense && depense.categorie.id == c.id ? 'selected' : ''}>${c.nom}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                </div>
                            </div>

                            <%-- Colonne Droite --%>
                            <div class="col-md-6">
                                <div class="mb-3">
                                    <label for="description" class="form-label fw-semibold">Description / Motif</label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light"><i class="bi bi-chat-left-text"></i></span>
                                        <input type="text" id="description" name="description" class="form-control" value="${depense.description}" placeholder="Ex: Facture Senelec, Abonnement Internet..." required>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label for="lieu" class="form-label fw-semibold">Établissement / Lieu <span class="text-muted fw-normal small">(Optionnel)</span></label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light"><i class="bi bi-geo-alt"></i></span>
                                        <input type="text" id="lieu" name="lieu" class="form-control" value="${depense.lieu}" placeholder="Ex: Supermarché, Station Service">
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label for="moyenPaiement" class="form-label fw-semibold">Méthode de règlement <span class="text-muted fw-normal small">(Optionnel)</span></label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light"><i class="bi bi-credit-card"></i></span>
                                        <select id="moyenPaiement" name="moyenPaiement" class="form-select">
                                            <option value="">-- Choisir --</option>
                                            <option value="Carte" ${depense.moyenPaiement == 'Carte' ? 'selected' : ''}>Carte bancaire</option>
                                            <option value="Espèces" ${depense.moyenPaiement == 'Espèces' ? 'selected' : ''}>Espèces</option>
                                            <option value="Mobile Money" ${depense.moyenPaiement == 'Mobile Money' ? 'selected' : ''}>Mobile Money (Orange Money/Wave)</option>
                                            <option value="Virement" ${depense.moyenPaiement == 'Virement' ? 'selected' : ''}>Virement bancaire</option>
                                        </select>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <hr class="text-muted my-4">

                        <div class="d-flex gap-2 justify-content-end">
                            <a href="${pageContext.request.contextPath}/depenses" class="btn btn-light px-4 rounded-3">Retour</a>
                            <button type="submit" class="btn btn-dark px-4 rounded-3">
                                <i class="bi bi-check-circle me-1"></i> Confirmer la transaction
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