<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <title>Mon Profil - SamaXaliss</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
</head>
<body class="bg-light">

<%-- Inclusion de votre Sidebar --%>
<%@ include file="/WEB-INF/views/layouts/navbar.jsp" %>

<div class="container mt-5">
  <div class="row justify-content-center">
    <div class="col-md-8">

      <c:if test="${not empty erreur}">
        <div class="alert alert-danger rounded-3">${erreur}</div>
      </c:if>

      <c:if test="${param.success eq 'true'}">
        <div class="alert alert-success rounded-3">Profil mis à jour avec succès !</div>
      </c:if>

      <div class="card border-0 shadow-sm rounded-4 overflow-hidden">
        <%-- En-tête dégradé étendu pour donner de l'espace --%>
        <div style="background: linear-gradient(135deg, #111 0%, #E04F00 100%); height: 140px;"></div>

        <div class="card-body pt-0 px-4 pb-4">

          <%-- Zone Avatar --%>
          <div class="d-flex align-items-end mb-4" style="margin-top: -50px; padding-left: 10px;">
            <c:choose>
              <c:when test="${not empty sessionScope.utilisateur.photoProfil}">
                <img src="${pageContext.request.contextPath}/uploads/${sessionScope.utilisateur.photoProfil}"
                     alt="Profil" class="rounded-circle border border-4 border-white shadow-lg"
                     style="width: 120px; height: 120px; object-fit: cover; background-color: #fff; z-index: 10;">
              </c:when>
              <c:otherwise>
                <div class="rounded-circle border border-4 border-white shadow-lg d-flex align-items-center justify-content-center text-dark fw-bold"
                     style="width: 120px; height: 120px; background-color: #ff9f1c; font-size: 2.8rem; z-index: 10;">
                    ${fn:toUpperCase(fn:substring(sessionScope.utilisateur.nom, 0, 1))}
                </div>
              </c:otherwise>
            </c:choose>

            <%-- Textes positionnés en noir uni --%>
            <div class="ms-4 mb-1" style="z-index: 10;">
              <h2 class="fw-extrabold mb-1 text-dark" style="font-size: 1.8rem; font-weight: 800;">
                ${sessionScope.utilisateur.nom}
              </h2>
              <p class="mb-0 fw-medium text-muted" style="font-size: 0.95rem;">
                <i class="bi bi-envelope-fill me-2" style="color: #E04F00;"></i>${sessionScope.utilisateur.email}
              </p>
            </div>
          </div>

          <div class="pt-2">
            <hr class="text-muted opacity-25">
          </div>

          <%-- CONDITION JSTL : BASCULE ENTRE MODE AFFICHAGE ET MODE MODIFICATION --%>
          <c:choose>

            <%-- 1. MODE ÉDITION / FORMULAIRE --%>
            <c:when test="${modeEdition eq true}">
              <h5 class="fw-bold mb-4 text-dark"><i class="bi bi-pencil-square me-2 text-warning"></i>Modifier mes informations</h5>

              <%-- AJOUT DE l'enctype pour pouvoir envoyer le fichier image --%>
              <form action="${pageContext.request.contextPath}/profil" method="post" enctype="multipart/form-data">
                <div class="row g-3">
                  <div class="col-md-6">
                    <label class="form-label fw-semibold text-secondary">Nom complet</label>
                    <input type="text" name="nom" class="form-control px-3 py-2 rounded-3" value="${sessionScope.utilisateur.nom}" required>
                  </div>
                  <div class="col-md-6">
                    <label class="form-label fw-semibold text-secondary">Adresse Email</label>
                    <input type="email" name="email" class="form-control px-3 py-2 rounded-3" value="${sessionScope.utilisateur.email}" required>
                  </div>
                  <div class="col-md-6">
                    <label class="form-label fw-semibold text-secondary">Devise Monétaire</label>
                    <select name="devise" class="form-select px-3 py-2 rounded-3">
                      <option value="CFA" ${sessionScope.utilisateur.devise eq 'CFA' ? 'selected' : ''}>CFA (FCFA)</option>
                      <option value="EUR" ${sessionScope.utilisateur.devise eq 'EUR' ? 'selected' : ''}>Euro (€)</option>
                      <option value="USD" ${sessionScope.utilisateur.devise eq 'USD' ? 'selected' : ''}>Dollar ($)</option>
                    </select>
                  </div>

                    <%-- NOUVEAU CHAMP : PHOTO DE PROFIL --%>
                  <div class="col-md-6">
                    <label class="form-label fw-semibold text-secondary">Photo de profil</label>
                    <input type="file" name="photoProfil" class="form-control px-3 py-2 rounded-3" accept="image/*">
                    <div class="form-text text-muted small">Laissez vide pour conserver la photo actuelle.</div>
                  </div>
                </div>

                <div class="d-flex gap-2 justify-content-end mt-4 pt-3 border-top border-light">
                  <a href="${pageContext.request.contextPath}/profil" class="btn btn-light px-4 py-2 rounded-3 border">Annuler</a>
                  <button type="submit" class="btn btn-dark px-4 py-2 rounded-3" style="background-color: #E04F00; border:none;">Enregistrer</button>
                </div>
              </form>
            </c:when>

            <%-- 2. MODE AFFICHAGE SIMPLE (PAR DÉFAUT) --%>
            <c:otherwise>
              <h5 class="fw-bold mb-3 text-secondary">Détails du compte</h5>
              <div class="row g-3">
                <div class="col-sm-6">
                  <div class="bg-light p-3 rounded-3 border border-dark border-opacity-10">
                    <small class="text-muted d-block fw-semibold text-uppercase" style="font-size: 0.75rem;">Identifiant unique</small>
                    <span class="fw-bold text-dark"># ${sessionScope.utilisateur.id}</span>
                  </div>
                </div>
                <div class="col-sm-6">
                  <div class="bg-light p-3 rounded-3 border border-dark border-opacity-10">
                    <small class="text-muted d-block fw-semibold text-uppercase" style="font-size: 0.75rem;">Devise Monétaire</small>
                    <span class="fw-bold text-warning bg-dark bg-opacity-10 px-2 py-0.5 rounded">
                        ${sessionScope.utilisateur.devise}
                    </span>
                  </div>
                </div>
              </div>

              <%-- Actions de boutons --%>
              <div class="d-flex justify-content-between align-items-center mt-5 pt-3 border-top border-light">
                <a href="?action=supprimer"
                   class="btn btn-outline-danger px-4 py-2 rounded-3 fw-semibold small"
                   onclick="return confirm('⚠️ Êtes-vous absolument sûr de vouloir supprimer définitivement votre compte ? Cette action effacera également toutes vos dépenses associées.');">
                  <i class="bi bi-trash3 me-2"></i> Supprimer mon compte
                </a>

                <a href="${pageContext.request.contextPath}/profil?action=modifier"
                   class="btn btn-warning text-dark fw-bold px-4 py-2 rounded-3 shadow-sm"
                   style="background-color: #ff9f1c; border: none;">
                  <i class="bi bi-pencil-square me-2"></i> Modifier mes informations
                </a>
              </div>
            </c:otherwise>

          </c:choose>

        </div>
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>