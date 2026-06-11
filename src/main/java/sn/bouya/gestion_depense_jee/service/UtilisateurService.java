package sn.bouya.gestion_depense_jee.service;

import sn.bouya.gestion_depense_jee.dao.impl.IUtilisateurDAO;
import sn.bouya.gestion_depense_jee.model.Utilisateur;
import sn.bouya.gestion_depense_jee.service.impl.IUtilisateurService;
import sn.bouya.gestion_depense_jee.util.PasswordUtil;
import sn.bouya.gestion_depense_jee.util.ValidationException;
import sn.bouya.gestion_depense_jee.util.ValidatorUtil;

public class UtilisateurService implements IUtilisateurService {

    private final IUtilisateurDAO dao;

    public UtilisateurService(IUtilisateurDAO dao) {
        this.dao = dao;
    }

    @Override
    public void register(String nom, String email, String password, String devise, String photoProfil) {
        // 1. Validations de base des champs de texte
        ValidatorUtil v = new ValidatorUtil()
                .required(nom,      "Nom")
                .required(email,    "Email")
                .required(password, "Mot de passe")
                .required(devise,   "Devise")
                .email(email)
                .minLength(password, 6, "Mot de passe")
                .maxLength(nom, 50, "Nom");

        // 2. Validation de sécurité optionnelle pour l'extension de la photo de profil
        if (photoProfil != null && !photoProfil.isEmpty()) {
            String lower = photoProfil.toLowerCase();
            if (!lower.endsWith(".jpg") && !lower.endsWith(".jpeg") && !lower.endsWith(".png") && !lower.endsWith(".gif")) {
                throw new ValidationException("Le fichier de profil doit être une image (jpg, jpeg, png, gif)");
            }
        }

        // Si le validateur a accumulé des erreurs, on bloque l'inscription
        if (v.hasErrors()) throw new ValidationException(v.getErrors());

        // 3. Vérification de l'unicité de l'email
        if (dao.findByEmail(email) != null)
            throw new ValidationException("Cet email est déjà utilisé");

        // 4. Hachage du mot de passe
        String hash = PasswordUtil.hash(password);

        // 5. Création et configuration complète de l'objet Utilisateur
        Utilisateur nouvelUtilisateur = new Utilisateur(nom, email, hash);
        nouvelUtilisateur.setDevise(devise);
        nouvelUtilisateur.setPhotoProfil(photoProfil); // Sera null si aucune photo n'a été fournie

        // Enregistrement en Base de données
        dao.save(nouvelUtilisateur);
    }

    @Override
    public Utilisateur login(String email, String password) {
        ValidatorUtil v = new ValidatorUtil()
                .required(email,    "Email")
                .required(password, "Mot de passe");

        if (v.hasErrors()) throw new ValidationException(v.getErrors());

        Utilisateur utilisateur = dao.findByEmail(email);

        if (utilisateur == null || !PasswordUtil.verify(password, utilisateur.getPassword()))
            throw new ValidationException("Email ou mot de passe incorrect");

        return utilisateur;
    }

    @Override
    public void update(Utilisateur u) {
        dao.update(u);
    }

    @Override
    public void updateProfile(Utilisateur u, String nom, String email, String devise) {
        // Validation des nouveaux champs saisis
        ValidatorUtil v = new ValidatorUtil()
                .required(nom,   "Nom")
                .required(email, "Email")
                .required(devise,"Devise")
                .email(email)
                .maxLength(nom, 50, "Nom");

        if (v.hasErrors()) throw new ValidationException(v.getErrors());

        // Vérification de l'unicité de l'email uniquement si l'utilisateur a changé d'adresse email
        if (!u.getEmail().equalsIgnoreCase(email)) {
            if (dao.findByEmail(email) != null) {
                throw new ValidationException("Cet email est déjà utilisé par un autre compte");
            }
        }

        // Application des modifications sur l'entité managée
        u.setNom(nom.trim());
        u.setEmail(email.trim());
        u.setDevise(devise.trim());

        // Sauvegarde via le DAO
        dao.update(u);
    }

    @Override
    public void deleteAccount(int id) {
        dao.delete(id);
    }
}