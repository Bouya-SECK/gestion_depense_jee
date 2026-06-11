package sn.bouya.gestion_depense_jee.controller.auth;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import sn.bouya.gestion_depense_jee.dao.UtilisateurDAO;
import sn.bouya.gestion_depense_jee.model.Utilisateur;
import sn.bouya.gestion_depense_jee.service.UtilisateurService;
import sn.bouya.gestion_depense_jee.service.impl.IUtilisateurService;
import sn.bouya.gestion_depense_jee.util.ValidationException;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final IUtilisateurService service = new UtilisateurService(new UtilisateurDAO());

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        req.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        try {
            Utilisateur utilisateur = service.login(
                                                    req.getParameter("email"),
                                                    req.getParameter("password")
            );

            HttpSession session = req.getSession();
            session.setAttribute("utilisateur", utilisateur);
            resp.sendRedirect(req.getContextPath() + "/accueil");

        } catch (ValidationException e) {
            req.setAttribute("erreur", e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/auth/login.jsp")
                    .forward(req, resp);
        }
    }
}