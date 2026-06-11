<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr" class="h-full">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sama Xaliss - Inscription</title>
    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Google Fonts & Icons -->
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
                            hover: '#C84600',
                            muted: '#A1A1AA'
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
            background: rgba(30, 30, 35, 0.45);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
        }
        /* Ajustement responsive pour masquer ou réduire l'illustration sur petits écrans */
        @media (max-width: 768px) {
            body {
                background: linear-gradient(rgba(0, 0, 0, 0.5), rgba(0, 0, 0, 0.65)),
                url('https://images.unsplash.com/photo-1578894381163-e72c17f2d45f?q=80&w=1920') no-repeat center center fixed;
                background-size: cover;
            }
        }
    </style>
</head>
<body class="min-h-full flex items-center justify-center p-4 md:p-6 antialiased text-gray-200">

<!-- Conteneur Transparent Glassmorphism -->
<div class="w-full max-w-2xl glass-card border border-white/10 rounded-3xl p-6 sm:p-8 shadow-2xl my-6">

    <!-- En-tête / Logo -->
    <div class="flex items-center justify-center gap-2 mb-4">
        <div class="w-8 h-8 rounded-full border-2 border-brand flex items-center justify-center bg-black/30">
            <i class="bi bi-graph-up-arrow text-xs text-white"></i>
        </div>
        <h1 class="text-2xl font-extrabold tracking-tight text-white">
            Sama<span class="text-brand">Xaliss</span>
        </h1>
    </div>

    <!-- Header text -->
    <div class="text-center mb-6">
        <h2 class="text-xl sm:text-2xl font-bold text-white mb-1">Créer Votre Compte Personnel</h2>
        <p class="text-gray-300 text-xs sm:text-sm">Rejoignez Sama Xaliss et commencez à maîtriser vos finances aujourd'hui.</p>
    </div>

    <!-- Affichage des erreurs -->
    <c:if test="${not empty erreur}">
        <div class="mb-5 p-3 bg-rose-500/10 border border-rose-500/20 text-rose-400 text-xs rounded-xl text-center">
            <i class="bi bi-exclamation-triangle me-1"></i> ${erreur}
        </div>
    </c:if>

    <!-- Formulaire d'inscription lié à l'entité Utilisateur -->
    <form method="post" action="${pageContext.request.contextPath}/register" enctype="multipart/form-data" class="space-y-5">

        <!-- PHOTO DE PROFIL & NOM COMPLET -->
        <div class="grid grid-cols-1 md:grid-cols-12 gap-4 items-center">
            <!-- Zone Photo de Profil -->
            <div class="md:col-span-4 flex flex-col items-center border-b md:border-b-0 md:border-r border-white/10 pb-4 md:pb-0 md:pr-4">
                <span class="block text-xs font-semibold text-gray-300 mb-2 self-start md:self-center">Photo de Profil</span>
                <input type="file" id="photoFile" name="photoFile" accept="image/*" class="hidden">
                <label for="photoFile" class="relative w-24 h-24 group cursor-pointer block">
                    <div id="avatarPreview" class="w-full h-full rounded-full bg-black/40 border-2 border-dashed border-white/20 flex flex-col items-center justify-center text-center p-2 transition-colors group-hover:border-brand">
                        <i class="bi bi-camera text-xl text-gray-400 mb-1"></i>
                        <span class="text-[9px] text-gray-400 leading-tight">Téléchargez votre photo (Optionnel)</span>
                    </div>
                </label>
            </div>

            <!-- Zone Informations Personnelles (Attribut 'nom') -->
            <div class="md:col-span-8 space-y-2">
                <label for="nom" class="block text-xs font-semibold text-gray-300">Informations Personnelles</label>
                <div class="relative flex items-center">
                    <i class="bi bi-person absolute left-4 text-gray-400 text-base"></i>
                    <input type="text" id="nom" name="nom" required placeholder="Nom complet (ex: Modou Diop)"
                           class="w-full pl-11 pr-4 py-2.5 bg-white border border-transparent rounded-xl text-sm text-neutral-900 placeholder-gray-400 focus:outline-none focus:border-brand transition-all">
                </div>
            </div>
        </div>

        <!-- COORDONNÉES (Attribut 'email') -->
        <div class="space-y-2">
            <label for="email" class="block text-xs font-semibold text-gray-300">Coordonnées</label>
            <div class="relative flex items-center">
                <span class="absolute left-4 text-gray-400 text-sm font-medium">@</span>
                <input type="email" id="email" name="email" required placeholder="Adresse Email"
                       class="w-full pl-10 pr-4 py-2.5 bg-white border border-transparent rounded-xl text-sm text-neutral-900 placeholder-gray-400 focus:outline-none focus:border-brand transition-all">
            </div>
        </div>

        <!-- SÉCURITÉ (Attribut 'password') -->
        <div class="space-y-2">
            <label for="password" class="block text-xs font-semibold text-gray-300">Sécurité</label>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                <div class="relative flex items-center">
                    <i class="bi bi-lock absolute left-4 text-gray-400 text-base"></i>
                    <input type="password" id="password" name="password" required placeholder="Mot de Passe"
                           class="w-full pl-11 pr-10 py-2.5 bg-white border border-transparent rounded-xl text-sm text-neutral-900 placeholder-gray-400 focus:outline-none focus:border-brand transition-all">
                    <i class="bi bi-eye-slash absolute right-4 text-gray-400 cursor-pointer hover:text-neutral-600" id="togglePassword"></i>
                </div>
                <div class="relative flex items-center">
                    <i class="bi bi-shield-check absolute left-4 text-gray-400 text-base"></i>
                    <input type="password" id="confirmPassword" required placeholder="Confirmer le Mot de Passe"
                           class="w-full pl-11 pr-4 py-2.5 bg-white border border-transparent rounded-xl text-sm text-neutral-900 placeholder-gray-400 focus:outline-none focus:border-brand transition-all">
                </div>
            </div>
            <div class="flex gap-1.5 px-1 pt-1">
                <div class="h-1 w-full bg-emerald-500 rounded-full"></div>
                <div class="h-1 w-full bg-emerald-500 rounded-full"></div>
                <div class="h-1 w-full bg-neutral-600 rounded-full"></div>
                <div class="h-1 w-full bg-neutral-600 rounded-full"></div>
            </div>
        </div>

        <!-- PREFERENCES (Attribut 'devise') -->
        <div class="space-y-2">
            <label for="devise" class="block text-xs font-semibold text-gray-300">Informations Bancaires / Préférences</label>
            <div class="relative flex items-center">
                <select id="devise" name="devise" required
                        class="w-full pl-4 pr-10 py-2.5 bg-white border border-transparent rounded-xl text-sm text-neutral-900 focus:outline-none focus:border-brand appearance-none cursor-pointer">
                    <option value="CFA" selected>Devise Principale : Franc CFA (CFA)</option>
                    <option value="EUR">Devise Principale : Euro (€)</option>
                    <option value="USD">Devise Principale : Dollar ($)</option>
                </select>
                <i class="bi bi-chevron-down absolute right-4 text-xs text-neutral-500 pointer-events-none"></i>
            </div>
        </div>

        <!-- Case à cocher -->
        <div class="flex items-start gap-2.5 px-1 pt-1">
            <input type="checkbox" id="terms" required class="mt-0.5 accent-brand rounded">
            <label for="terms" class="text-xs text-gray-300 leading-tight cursor-pointer select-none">
                J'accepte les Conditions d'Utilisation et la Politique de Confidentialité.
            </label>
        </div>

        <!-- Bouton Soumettre -->
        <button type="submit"
                class="w-full !mt-6 py-3 px-4 bg-brand hover:bg-brand-hover text-white font-bold text-sm tracking-wide uppercase rounded-full shadow-lg shadow-brand/20 transition-all duration-200 transform active:scale-[0.99]">
            S'Inscrire Maintenant
        </button>
    </form>

    <!-- Lien de bascule -->
    <div class="text-center mt-6 text-sm text-gray-300">
        Déjà un compte ?
        <a href="${pageContext.request.contextPath}/login" class="text-brand font-semibold hover:underline ms-1">Se Connecter</a>
    </div>

</div>

<script>
    // Aperçu de l'avatar circulaire
    document.getElementById('photoFile').addEventListener('change', function(event) {
        const file = event.target.files[0];
        if (file) {
            const reader = new FileReader();
            reader.onload = function(e) {
                const previewContainer = document.getElementById('avatarPreview');
                previewContainer.innerHTML = '<img src="' + e.target.result + '" class="w-full h-full object-cover rounded-full" alt="Aperçu">';
                previewContainer.classList.remove('border-dashed', 'p-2');
                previewContainer.classList.add('border-solid');
            };
            reader.readAsDataURL(file);
        }
    });

    // Visibilité du mot de passe
    const togglePassword = document.getElementById('togglePassword');
    const passwordInput = document.getElementById('password');

    togglePassword.addEventListener('click', function() {
        const isPassword = passwordInput.getAttribute('type') === 'password';
        passwordInput.setAttribute('type', isPassword ? 'text' : 'password');
        this.classList.toggle('bi-eye');
        this.classList.toggle('bi-eye-slash');
    });
</script>

</body>
</html>