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
import sn.bouya.gestion_depense_jee.service.impl.ICategorieService;
import sn.bouya.gestion_depense_jee.service.impl.IDepenseService;
import sn.bouya.gestion_depense_jee.util.ValidationException;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/depenses")
public class DepenseServlet extends HttpServlet {

    private final IDepenseService depenseService =
            new DepenseService(new DepenseDAO(), new CategorieDAO());

    private final ICategorieService categorieService =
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
                Utilisateur u = (Utilisateur)
                        req.getSession().getAttribute("utilisateur");

                // Récupérer tous les dépenses
                List<Depense> toutesDepenses = depenseService
                        .findByUtilisateur(u.getId());

                // Filtre par catégorie
                String categorieFiltre = req.getParameter("categorie");
                if (categorieFiltre != null && !categorieFiltre.isEmpty()) {
                    toutesDepenses = toutesDepenses.stream()
                            .filter(d -> d.getCategorie().getNom()
                                    .equalsIgnoreCase(categorieFiltre))
                            .collect(Collectors.toList());
                }

                // Filtre par mois (Corrigé pour LocalDate)
                String moisFiltre = req.getParameter("mois");
                if (moisFiltre != null && !moisFiltre.isEmpty()) {
                    try {
                        int moisSelectionne = Integer.parseInt(moisFiltre);
                        toutesDepenses = toutesDepenses.stream()
                                .filter(d -> {
                                    if (d.getDate() != null) {
                                        // d.getDate() renvoie déjà un LocalDate ou supporte une conversion propre
                                        // On utilise instanceof pour être 100% sûr ou un parse textuel universel
                                        if (d.getDate() instanceof LocalDate) {
                                            return ((LocalDate) d.getDate()).getMonthValue() == moisSelectionne;
                                        } else {
                                            // Sécurité si le type effectif est interprété comme un autre type temporel
                                            String dateStr = d.getDate().toString(); // Format YYYY-MM-DD
                                            return Integer.parseInt(dateStr.substring(5, 7)) == moisSelectionne;
                                        }
                                    }
                                    return false;
                                })
                                .collect(Collectors.toList());
                    } catch (Exception ignored) {}
                }

                // Pagination
                int page        = 1;
                int parPage     = 7;
                String pageParam = req.getParameter("page");
                if (pageParam != null) {
                    try { page = Integer.parseInt(pageParam); }
                    catch (NumberFormatException ignored) {}
                }

                int total      = toutesDepenses.size();
                int totalPages = (int) Math.ceil((double) total / parPage);
                int debut      = (page - 1) * parPage;
                int fin        = Math.min(debut + parPage, total);

                List<Depense> depensesPage = toutesDepenses.subList(debut, fin);

                // Catégories pour le filtre
                req.setAttribute("depenses",        depensesPage);
                req.setAttribute("categories",      categorieService
                        .findByUtilisateur(utilisateur.getId()));
                req.setAttribute("categorieFiltre", categorieFiltre);
                req.setAttribute("moisFiltre",      moisFiltre);
                req.setAttribute("page",            page);
                req.setAttribute("totalPages",      totalPages);
                req.setAttribute("total",           total);

                req.getRequestDispatcher("/WEB-INF/views/depenses/list.jsp")
                        .forward(req, resp);
            }

            case "nouveau" -> {
                req.setAttribute("categories",
                        categorieService.findByUtilisateur(utilisateur.getId()));
                req.getRequestDispatcher("/WEB-INF/views/depenses/formulaire.jsp")
                        .forward(req, resp);
            }

            case "modifier" -> {
                int id = Integer.parseInt(req.getParameter("id"));
                req.setAttribute("depense",    depenseService.findById(id));
                req.setAttribute("categories",
                        categorieService.findByUtilisateur(utilisateur.getId()));
                req.getRequestDispatcher("/WEB-INF/views/depenses/formulaire.jsp")
                        .forward(req, resp);
            }

            case "supprimer" -> {
                int id = Integer.parseInt(req.getParameter("id"));
                depenseService.delete(id);
                resp.sendRedirect(req.getContextPath() + "/depenses");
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

        try {
            if ("ajouter".equals(action)) {
                depenseService.save(
                        req.getParameter("montant"),
                        req.getParameter("date"),
                        req.getParameter("description"),
                        req.getParameter("lieu"),
                        req.getParameter("moyenPaiement"),
                        Integer.parseInt(req.getParameter("categorieId")),
                        utilisateur
                );

            } else if ("modifier".equals(action)) {
                depenseService.update(
                        Integer.parseInt(req.getParameter("id")),
                        req.getParameter("montant"),
                        req.getParameter("date"),
                        req.getParameter("description"),
                        req.getParameter("lieu"),
                        req.getParameter("moyenPaiement"),
                        Integer.parseInt(req.getParameter("categorieId"))
                );
            }
            resp.sendRedirect(req.getContextPath() + "/depenses");

        } catch (ValidationException e) {
            req.setAttribute("erreur", e.getMessage());
            req.setAttribute("categories",
                    categorieService.findByUtilisateur(utilisateur.getId()));
            req.getRequestDispatcher("/WEB-INF/views/depenses/formulaire.jsp")
                    .forward(req, resp);
        }
    }
}