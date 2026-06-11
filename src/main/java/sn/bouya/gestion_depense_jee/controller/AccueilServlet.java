package sn.bouya.gestion_depense_jee.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import sn.bouya.gestion_depense_jee.dao.CategorieDAO;
import sn.bouya.gestion_depense_jee.dao.DepenseDAO;
import sn.bouya.gestion_depense_jee.model.Depense;
import sn.bouya.gestion_depense_jee.model.Utilisateur;
import sn.bouya.gestion_depense_jee.service.CategorieService;
import sn.bouya.gestion_depense_jee.service.DepenseService;

import java.io.IOException;
import java.util.List;
import java.util.Map; // <-- AJOUT : Pour stocker les totaux par catégorie
import java.util.stream.Collectors; // <-- AJOUT : Pour utiliser les Collectors de l'API Stream

@WebServlet("/accueil")
public class AccueilServlet extends HttpServlet {

    private final DepenseService depenseService =
            new DepenseService(new DepenseDAO(), new CategorieDAO());

    private final CategorieService categorieService =
            new CategorieService(new CategorieDAO());

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Utilisateur utilisateur = (Utilisateur)
                req.getSession().getAttribute("utilisateur");

        // Sécurité de base : si la session a expiré, on redirige vers la connexion
        if (utilisateur == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // Récupérer les dépenses de l'utilisateur
        List<Depense> depenses = depenseService
                .findByUtilisateur(utilisateur.getId());

        // Calculer le total global
        double total = depenses.stream()
                .mapToDouble(Depense::getMontant)
                .sum();

        // --- AJOUT POUR LE GRAPHIQUE ---
        // On regroupe les dépenses par le NOM de la catégorie et on somme les montants
        Map<String, Double> categoriesTotaux = depenses.stream()
                .collect(Collectors.groupingBy(
                        d -> d.getCategorie().getNom(),
                        Collectors.summingDouble(Depense::getMontant)
                ));
        // -------------------------------

        req.setAttribute("depenses",   depenses);
        req.setAttribute("total",      total);
        req.setAttribute("categories", categorieService
                .findByUtilisateur(utilisateur.getId()));

        // On pousse la Map dans la requête pour que Chart.js puisse la lire dans la JSP
        req.setAttribute("categoriesTotaux", categoriesTotaux);

        req.getRequestDispatcher("/WEB-INF/views/accueil.jsp")
                .forward(req, resp);
    }
}