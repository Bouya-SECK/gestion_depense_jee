package sn.bouya.gestion_depense_jee.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import sn.bouya.gestion_depense_jee.dao.CategorieDAO;
import sn.bouya.gestion_depense_jee.model.Utilisateur;
import sn.bouya.gestion_depense_jee.service.CategorieService;
import sn.bouya.gestion_depense_jee.service.impl.ICategorieService;
import sn.bouya.gestion_depense_jee.util.ValidationException;

import java.io.IOException;

@WebServlet("/categories")
public class CategorieServlet extends HttpServlet {

    private final ICategorieService service =
            new CategorieService(new CategorieDAO());

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Utilisateur utilisateur = (Utilisateur)
                req.getSession().getAttribute("utilisateur");

        String action = req.getParameter("action");
        if (action == null) action = "liste";

        switch (action) {

            case "liste" -> {
                req.setAttribute("categories",
                        service.findByUtilisateur(utilisateur.getId()));
                req.getRequestDispatcher("/WEB-INF/views/categories/list.jsp")
                        .forward(req, resp);
            }

            case "nouveau" -> {
                req.getRequestDispatcher("/WEB-INF/views/categories/formulaire.jsp")
                        .forward(req, resp);
            }

            case "modifier" -> {
                int id = Integer.parseInt(req.getParameter("id"));
                req.setAttribute("categorie", service.findById(id));
                req.getRequestDispatcher("/WEB-INF/views/categories/formulaire.jsp")
                        .forward(req, resp);
            }

            case "supprimer" -> {
                try {
                    int id = Integer.parseInt(req.getParameter("id"));
                    service.delete(id);
                    resp.sendRedirect(req.getContextPath() + "/categories");
                } catch (ValidationException e) {
                    req.setAttribute("erreur", e.getMessage());
                    req.setAttribute("categories",
                            service.findByUtilisateur(utilisateur.getId()));
                    req.getRequestDispatcher("/WEB-INF/views/categories/list.jsp")
                            .forward(req, resp);
                }
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        Utilisateur utilisateur = (Utilisateur)
                req.getSession().getAttribute("utilisateur");

        String action = req.getParameter("action");
        String nom    = req.getParameter("nom");

        try {
            if ("ajouter".equals(action)) {
                service.save(nom, utilisateur);

            } else if ("modifier".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                service.update(id, nom);
            }
            resp.sendRedirect(req.getContextPath() + "/categories");

        } catch (ValidationException e) {
            req.setAttribute("erreur", e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/categories/formulaire.jsp")
                    .forward(req, resp);
        }
    }
}