package sn.bouya.gestion_depense_jee.controller.auth;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import sn.bouya.gestion_depense_jee.dao.CategorieDAO;
import sn.bouya.gestion_depense_jee.dao.UtilisateurDAO;
import sn.bouya.gestion_depense_jee.model.Utilisateur;
import sn.bouya.gestion_depense_jee.service.CategorieService;
import sn.bouya.gestion_depense_jee.service.UtilisateurService;
import sn.bouya.gestion_depense_jee.service.impl.ICategorieService;
import sn.bouya.gestion_depense_jee.service.impl.IUtilisateurService;
import sn.bouya.gestion_depense_jee.util.ValidationException;

import java.io.File;
import java.io.IOException;
import java.util.UUID;

@WebServlet("/register")
// CRUCIAL : Permet à la servlet de comprendre et traiter les fichiers (max 5Mo ici)
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 1,  // 1 Mo
        maxFileSize = 1024 * 1024 * 5,       // 5 Mo
        maxRequestSize = 1024 * 1024 * 10    // 10 Mo
)
public class RegisterServlet extends HttpServlet {

    private final IUtilisateurService utilisateurService =
            new UtilisateurService(new UtilisateurDAO());

    private final ICategorieService categorieService =
            new CategorieService(new CategorieDAO());

    // Nom du dossier où stocker les images sur le serveur
    private static final String UPLOAD_DIR = "uploads";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/auth/register.jsp")
                .forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        try {
            String nom = req.getParameter("nom");
            String email = req.getParameter("email");
            String password = req.getParameter("password");
            String devise = req.getParameter("devise"); // On récupère la devise choisie

            // --- GESTION DE L'UPLOAD DE LA PHOTO DE PROFIL ---
            String nomFichierUnique = null;
            Part filePart = req.getPart("photoFile"); // "photoFile" correspond au 'name' dans le JSP

            if (filePart != null && filePart.getSize() > 0) {
                // 1. Déterminer le chemin absolu du dossier de stockage (dans le dossier déployé de Tomcat)
                String appPath = req.getServletContext().getRealPath("");
                String savePath = appPath + File.separator + UPLOAD_DIR;

                // Créer le dossier s'il n'existe pas
                File fileSaveDir = new File(savePath);
                if (!fileSaveDir.exists()) {
                    fileSaveDir.mkdir();
                }

                // 2. Extraire le nom d'origine et générer un nom unique (ex: 550e8400-e29b-..._image.jpg)
                String nomOrigine = getSubmittedFileName(filePart);
                nomFichierUnique = UUID.randomUUID().toString() + "_" + nomOrigine;

                // 3. Sauvegarder le fichier sur le serveur
                filePart.write(savePath + File.separator + nomFichierUnique);
            }
            // -------------------------------------------------

            // ATTENTION : Modifie ta méthode register() dans ton UtilisateurService
            // pour accepter également 'devise' et 'nomFichierUnique' !
            utilisateurService.register(
                    nom,
                    email,
                    password,
                    devise,
                    nomFichierUnique
            );

            // Récupérer l'utilisateur créé
            Utilisateur utilisateur = utilisateurService.login(email, password);

            // Créer les catégories par défaut
            categorieService.creerCategoriesParDefaut(utilisateur);

            resp.sendRedirect(req.getContextPath() + "/login?success=true");

        } catch (ValidationException e) {
            req.setAttribute("erreur", e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/auth/register.jsp")
                    .forward(req, resp);
        }
    }

    /**
     * Méthode utilitaire pour extraire le nom du fichier depuis le header HTTP du Part
     */
    private String getSubmittedFileName(Part part) {
        for (String content : part.getHeader("content-disposition").split(";")) {
            if (content.trim().startsWith("filename")) {
                return content.substring(content.indexOf('=') + 1).trim().replace("\"", "");
            }
        }
        return "default.jpg";
    }
}