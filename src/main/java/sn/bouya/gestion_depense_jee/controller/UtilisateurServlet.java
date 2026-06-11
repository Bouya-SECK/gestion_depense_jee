package sn.bouya.gestion_depense_jee.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import sn.bouya.gestion_depense_jee.dao.UtilisateurDAO;
import sn.bouya.gestion_depense_jee.model.Utilisateur;
import sn.bouya.gestion_depense_jee.service.UtilisateurService;
import sn.bouya.gestion_depense_jee.service.impl.IUtilisateurService;
import sn.bouya.gestion_depense_jee.util.ValidationException;

import java.io.File;
import java.io.IOException;
import java.util.UUID;

@WebServlet("/profil")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 2,  // 2 MB
        maxFileSize = 1024 * 1024 * 10,       // 10 MB
        maxRequestSize = 1024 * 1024 * 50     // 50 MB
)
public class UtilisateurServlet extends HttpServlet {

    private final IUtilisateurService utilisateurService =
            new UtilisateurService(new UtilisateurDAO());

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        Utilisateur utilisateur = (Utilisateur) session.getAttribute("utilisateur");

        if (utilisateur == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");

        if ("supprimer".equals(action)) {
            try {
                utilisateurService.deleteAccount(utilisateur.getId());
                session.invalidate();
                resp.sendRedirect(req.getContextPath() + "/login?message=compte_supprime");
                return;
            } catch (Exception e) {
                req.setAttribute("erreur", "Impossible de supprimer le compte.");
            }
        }

        if ("modifier".equals(action)) {
            req.setAttribute("modeEdition", true);
        }

        req.getRequestDispatcher("/WEB-INF/views/utilisateur/profil.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession();
        Utilisateur utilisateur = (Utilisateur) session.getAttribute("utilisateur");

        if (utilisateur == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String nom = req.getParameter("nom");
        String email = req.getParameter("email");
        String devise = req.getParameter("devise");

        // Gestion de la nouvelle photo de profil
        Part filePart = req.getPart("photoProfil");
        String nomFichierOptionnel = utilisateur.getPhotoProfil(); // Par défaut on garde l'ancienne

        if (filePart != null && filePart.getSize() > 0) {
            String depecheNom = filePart.getSubmittedFileName();

            // Validation de l'extension de l'image avant traitement
            if (depecheNom != null && !depecheNom.isEmpty()) {
                String lower = depecheNom.toLowerCase();
                if (lower.endsWith(".jpg") || lower.endsWith(".jpeg") || lower.endsWith(".png") || lower.endsWith(".gif")) {

                    // Définir le chemin du dossier "uploads" dans ton projet
                    String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
                    File uploadDir = new File(uploadPath);
                    if (!uploadDir.exists()) uploadDir.mkdir();

                    // Générer un nom unique pour éviter les doublons (ex: uuid_nom.png)
                    nomFichierOptionnel = UUID.randomUUID().toString() + "_" + depecheNom;
                    filePart.write(uploadPath + File.separator + nomFichierOptionnel);
                } else {
                    req.setAttribute("erreur", "Le fichier doit être une image valide (jpg, jpeg, png, gif).");
                    req.setAttribute("modeEdition", true);
                    req.getRequestDispatcher("/WEB-INF/views/utilisateur/profil.jsp").forward(req, resp);
                    return;
                }
            }
        }

        try {
            // Mettre à jour l'entité avec la nouvelle ou l'ancienne photo
            utilisateur.setPhotoProfil(nomFichierOptionnel);

            // Traitement et validation des autres champs via le service
            utilisateurService.updateProfile(utilisateur, nom, email, devise);

            // Mettre à jour la session en cours
            session.setAttribute("utilisateur", utilisateur);

            resp.sendRedirect(req.getContextPath() + "/profil?success=true");

        } catch (ValidationException e) {
            req.setAttribute("erreur", e.getMessage());
            req.setAttribute("modeEdition", true);
            req.getRequestDispatcher("/WEB-INF/views/utilisateur/profil.jsp").forward(req, resp);
        }
    }
}