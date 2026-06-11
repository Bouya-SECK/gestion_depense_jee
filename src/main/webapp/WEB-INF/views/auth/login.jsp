<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr" class="h-full">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sama Xaliss - Connexion</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: { sans: ['Plus Jakarta Sans', 'sans-serif'] },
                    colors: {
                        brand: {
                            DEFAULT: '#E04F00',
                            hover:   '#C84600',
                            muted:   '#A1A1AA'
                        }
                    }
                }
            }
        }
    </script>
    <style>
        body {
            background-image:
                    linear-gradient(rgba(0,0,0,0.55), rgba(0,0,0,0.65)),
                    url('https://images.unsplash.com/photo-1611348586840-ea9872d33411?q=80&w=1920&auto=format&fit=crop');
            background-size: cover;
            background-position: center center;
            background-attachment: fixed;
            background-repeat: no-repeat;
            min-height: 100vh;
        }
        .glass-card {
            background: rgba(20, 20, 25, 0.70);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
        }
    </style>
</head>

<body class="min-h-screen flex items-center justify-center p-4 antialiased text-gray-200">

<div class="w-full max-w-md">

    <%-- Logo --%>
    <div class="flex items-center justify-center gap-3 mb-8">
        <div style="width:40px; height:40px; border-radius:50%;
                    border:2px solid #E04F00; background:rgba(0,0,0,0.3);
                    display:flex; align-items:center; justify-content:center;">
            <i class="bi bi-graph-up-arrow" style="color:#E04F00; font-size:1rem;"></i>
        </div>
        <h1 class="text-3xl font-extrabold tracking-tight text-white">
            Sama<span style="color:#E04F00;">Xaliss</span>
        </h1>
    </div>

    <%-- Carte principale --%>
    <div class="glass-card border border-white/10 rounded-3xl p-8 shadow-2xl">

        <div class="text-center mb-8">
            <h2 class="text-2xl font-bold text-white mb-2">Connexion</h2>
            <p class="text-gray-400 text-sm">
                Ravi de vous revoir ! Saisissez vos accès.
            </p>
        </div>

        <%-- Alertes --%>
        <c:if test="${param.success == 'true'}">
            <div class="mb-5 p-3 rounded-xl text-center text-xs"
                 style="background:rgba(16,185,129,0.1);
                        border:1px solid rgba(16,185,129,0.2);
                        color:#34d399;">
                <i class="bi bi-check-circle me-1"></i>
                Inscription réussie ! Connectez-vous.
            </div>
        </c:if>
        <c:if test="${not empty erreur}">
            <div class="mb-5 p-3 rounded-xl text-center text-xs"
                 style="background:rgba(239,68,68,0.1);
                        border:1px solid rgba(239,68,68,0.2);
                        color:#f87171;">
                <i class="bi bi-exclamation-triangle me-1"></i>
                    ${erreur}
            </div>
        </c:if>

        <%-- Formulaire --%>
        <form method="post" action="${pageContext.request.contextPath}/login" class="space-y-5">

            <%-- Email --%>
            <div>
                <label for="email" class="block text-xs font-semibold text-gray-300 mb-1.5">Adresse Email</label>
                <div class="relative flex items-center">
                    <span class="absolute left-4 text-gray-400 text-sm font-bold">@</span>
                    <input type="email" id="email" name="email"
                           required placeholder="adresse@email.com"
                           class="w-full pl-10 pr-4 py-3 bg-white border-2
                                  border-transparent rounded-xl text-sm
                                  text-neutral-900 placeholder-gray-400
                                  focus:outline-none transition-all"
                           style="focus-border-color:#E04F00;">
                </div>
            </div>

            <%-- Mot de passe --%>
            <div>
                <div class="flex justify-between items-center mb-1.5">
                    <label for="password"
                           class="block text-xs font-semibold text-gray-300">
                        Mot de passe
                    </label>
                    <a href="#" class="text-xs text-gray-400 hover:underline"
                       style="color:#E04F00; opacity:0.8;">
                        Oublié ?
                    </a>
                </div>
                <div class="relative flex items-center">
                    <i class="bi bi-lock absolute left-4 text-gray-400 text-base"></i>
                    <input type="password" id="password" name="password"
                           required placeholder="••••••••"
                           class="w-full pl-11 pr-12 py-3 bg-white border-2
                                  border-transparent rounded-xl text-sm
                                  text-neutral-900 placeholder-gray-400
                                  focus:outline-none transition-all">
                    <i class="bi bi-eye-slash absolute right-4 text-gray-400
                               cursor-pointer hover:text-neutral-600 text-base"
                       onclick="togglePassword()"></i>
                </div>
            </div>

            <%-- Bouton submit --%>
            <button type="submit"
                    class="w-full mt-2 py-3.5 px-4 text-white font-bold text-sm
                           tracking-widest uppercase rounded-full transition-all
                           duration-200 active:scale-95"
                    style="background: linear-gradient(135deg, #E04F00, #C84600);
                           box-shadow: 0 8px 25px rgba(224,79,0,0.35);">
                <i class="bi bi-box-arrow-in-right me-2"></i>
                Se connecter
            </button>
        </form>
    </div>

    <%-- Pied de page --%>
    <div class="text-center mt-6 text-sm text-gray-300">
        Pas encore de compte ?
        <a href="${pageContext.request.contextPath}/register"
           class="font-bold hover:underline ms-1"
           style="color:#E04F00;">
            S'Inscrire Maintenant
        </a>
    </div>
</div>

<script>
    function togglePassword() {
        const input = document.getElementById('password');
        const icon  = document.querySelector(
            '.bi-eye-slash, .bi-eye'
        );
        if (input.type === 'password') {
            input.type = 'text';
            icon.classList.replace('bi-eye-slash', 'bi-eye');
        } else {
            input.type = 'password';
            icon.classList.replace('bi-eye', 'bi-eye-slash');
        }
    }
</script>
</body>
</html>