package sn.bouya.gestion_depense_jee.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest  req  = (HttpServletRequest)  request;
        HttpServletResponse resp = (HttpServletResponse) response;

        String contextPath = req.getContextPath();
        String uri = req.getRequestURI();

        // On extrait le chemin après le nom du projet pour éviter les faux positifs
        String path = uri.substring(contextPath.length());

        // 1. Définition des accès publics (Pages, API et surtout les dossiers de composants/assets)
        boolean estPagePublique = path.equals("/login")
                || path.equals("/register")
                || path.startsWith("/api");

        boolean estRessourceStatique = path.startsWith("/assets/")
                || path.startsWith("/css/")
                || path.startsWith("/js/")
                || path.startsWith("/uploads/")
                || path.startsWith("/WEB-INF/"); // Indispensable pour autoriser les forwards vers les JSP

        // Si c'est une ressource publique ou un fichier statique, on laisse passer sans vérifier la session
        if (estPagePublique || estRessourceStatique) {
            chain.doFilter(request, response);
            return;
        }

        // 2. Vérification de la session pour les pages privées
        HttpSession session = req.getSession(false);
        boolean estConnecte = (session != null && session.getAttribute("utilisateur") != null);

        if (estConnecte) {
            // SÉCURITÉ CACHE : On force le navigateur à détruire le cache local de cette page privée.
            // C'est ce qui bloque définitivement le retour en arrière après déconnexion !
            resp.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
            resp.setHeader("Pragma", "no-cache"); // HTTP 1.0
            resp.setDateHeader("Expires", 0); // Proxies

            chain.doFilter(request, response);
        } else {
            // Redirection vers le login si tentative d'accès à une page privée sans session
            resp.sendRedirect(contextPath + "/login");
        }
    }

    @Override
    public void destroy() {}
}