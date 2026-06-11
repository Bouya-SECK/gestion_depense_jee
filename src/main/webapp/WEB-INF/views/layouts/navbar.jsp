<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<style>
    /* Configuration de la Sidebar fixe à gauche */
    .sidebar {
        position: fixed;
        top: 0;
        bottom: 0;
        left: 0;
        z-index: 100;
        width: 260px;
        box-shadow: 4px 0 15px rgba(0, 0, 0, 0.05);
    }

    /* ✨ Taille augmentée en pixels pour correspondre parfaitement à la hauteur du texte */
    .app-sidebar-logo {
        width: 45px;
        height: 45px;
        object-fit: contain;
        filter: drop-shadow(0 2px 5px rgba(0,0,0,0.25));
        display: inline-block;
    }

    /* Couleur jaune/orange foncé pour la partie Xaliss */
    .text-xaliss {
        color: #e05600;
    }

    /* Style des liens pour un rendu pro */
    .sidebar .nav-link {
        color: rgba(255, 255, 255, 0.75);
        padding: 0.8rem 1.5rem;
        border-radius: 0.5rem;
        margin: 0.2rem 0;
        transition: all 0.2s ease;
        display: flex;
        align-items: center;
        gap: 12px;
    }

    .sidebar .nav-link:hover {
        color: #fff;
        background-color: rgba(255, 255, 255, 0.1);
    }

    /* Style pour le lien de la page active */
    .sidebar .nav-link.active {
        color: #fff;
        background-color: #ff9f1c !important;
    }

    /* Ajustement global pour le contenu des autres pages */
    body {
        padding-left: 260px;
    }

    /* Style pour l'avatar avec initiale si pas de photo */
    .sidebar .avatar-initiale {
        background-color: #ff9f1c;
        color: #111111;
        font-weight: 700;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 50%;
        box-shadow: 0 2px 5px rgba(0,0,0,0.2);
    }

    .text-xaliss {
        color: #E04F00 !important;
    }

    /* Rendre le design adaptatif sur mobile */
    @media (max-width: 768px) {
        .sidebar {
            position: relative;
            width: 100%;
            height: auto !important;
        }
        body {
            padding-left: 0;
        }
    }
</style>

<div class="sidebar bg-dark d-flex flex-column p-3 text-white">

    <div class="px-3 pt-3 pb-3 border-bottom border-secondary border-opacity-25">
        <a class="text-decoration-none d-flex align-items-center gap-3"
           href="${pageContext.request.contextPath}/accueil">

            <div style="width:40px; height:40px; border-radius:50%;
                    border:2px solid #E04F00; background:rgba(0,0,0,0.3);
                    display:flex; align-items:center; justify-content:center; flex-shrink: 0;">
                <i class="bi bi-graph-up-arrow" style="color:#E04F00; font-size:1rem;"></i>
            </div>

            <h1 class="text-2xl font-extrabold text-white m-0" style="font-size: 1.5rem; font-weight: 800;">
                Sama<span class="text-xaliss">Xaliss</span>
            </h1>
        </a>
    </div>

    <c:if test="${not empty sessionScope.utilisateur}">
        <div class="d-flex align-items-center gap-3 px-3 py-3 mb-4 border-bottom border-secondary border-opacity-25">

            <div class="avatar-container">
                <c:choose>
                    <c:when test="${not empty sessionScope.utilisateur.photoProfil}">
                        <img src="${pageContext.request.contextPath}/uploads/${sessionScope.utilisateur.photoProfil}"
                             alt="Profil"
                             class="rounded-circle border border-2 border-warning shadow"
                             style="width: 64px; height: 64px; object-fit: cover;">
                    </c:when>

                    <c:otherwise>
                        <div class="avatar-initiale" style="width: 64px; height: 64px; font-size: 1.5rem;">
                            <c:choose>
                                <c:when test="${not empty sessionScope.utilisateur.nom}">
                                    ${fn:toUpperCase(fn:substring(sessionScope.utilisateur.nom, 0, 1))}
                                </c:when>
                                <c:otherwise>
                                    <i class="bi bi-person-fill"></i>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

            <div class="overflow-hidden">
                <p class="mb-0 fw-bold text-truncate text-white" style="font-size: 1rem;" title="${sessionScope.utilisateur.nom}">
                        ${sessionScope.utilisateur.nom}
                </p>
                <span class="badge bg-secondary bg-opacity-20 text-warning px-2 py-1 rounded-pill fw-semibold" style="font-size: 0.7rem; letter-spacing: 0.5px;">
                    En ligne
                </span>
            </div>
        </div>
    </c:if>

    <ul class="nav nav-pills flex-column mb-auto w-100">
        <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/accueil">
                <i class="bi bi-speedometer2 fs-5"></i> Tableau de bord
            </a>
        </li>
        <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/depenses">
                <i class="bi bi-cash-stack fs-5"></i> Mes Dépenses
            </a>
        </li>
        <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/categories">
                <i class="bi bi-tags fs-5"></i> Les Catégories
            </a>
        </li>
        <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/profil">
                <i class="bi bi-person-bounding-box fs-5"></i> Mon Profil
            </a>
        </li>
    </ul>

    <c:if test="${not empty sessionScope.utilisateur}">
        <div class="mt-auto pt-3 border-top border-secondary border-opacity-25 w-100">
            <a href="${pageContext.request.contextPath}/logout"
               class="btn btn-outline-danger w-100 d-flex align-items-center justify-content-center gap-2 py-2 rounded-3 fw-bold">
                <i class="bi bi-box-arrow-right"></i> Déconnexion
            </a>
        </div>
    </c:if>
</div>