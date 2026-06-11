package sn.bouya.gestion_depense_jee.service;

import sn.bouya.gestion_depense_jee.dao.impl.ICategorieDAO;
import sn.bouya.gestion_depense_jee.model.Categorie;
import sn.bouya.gestion_depense_jee.model.Utilisateur;
import sn.bouya.gestion_depense_jee.service.impl.ICategorieService;
import sn.bouya.gestion_depense_jee.util.ValidationException;
import sn.bouya.gestion_depense_jee.util.ValidatorUtil;

import java.util.List;

public class CategorieService implements ICategorieService {

    private final ICategorieDAO dao;

    // Catégories par défaut
    private static final String[] CATEGORIES_DEFAUT = {
            "Transport", "Nourriture", "Loyer",
            "Divertissement", "Santé", "Shopping", "Autres"
    };

    public CategorieService(ICategorieDAO dao) {
        this.dao = dao;
    }

    @Override
    public List<Categorie> findByUtilisateur(int utilisateurId) {
        return dao.findByUtilisateur(utilisateurId);
    }

    @Override
    public Categorie findById(int id) {
        return dao.findById(id);
    }

    @Override
    public void save(String nom, Utilisateur utilisateur) {
        ValidatorUtil v = new ValidatorUtil()
                .required(nom, "Nom")
                .maxLength(nom, 50, "Nom");

        if (v.hasErrors()) throw new ValidationException(v.getErrors());

        dao.save(new Categorie(nom, utilisateur));
    }

    @Override
    public void update(int id, String nom) {
        ValidatorUtil v = new ValidatorUtil()
                .required(nom, "Nom")
                .maxLength(nom, 50, "Nom");

        if (v.hasErrors()) throw new ValidationException(v.getErrors());

        Categorie c = dao.findById(id);
        if (c == null) throw new ValidationException("Catégorie non trouvée");

        c.setNom(nom);
        dao.update(c);
    }

    @Override
    public void delete(int id) {
        Categorie c = dao.findById(id);
        if (c == null) throw new ValidationException("Catégorie non trouvée");

        if (!c.getDepenses().isEmpty())
            throw new ValidationException(
                    "Impossible de supprimer — cette catégorie contient des dépenses"
            );

        dao.delete(id);
    }

    @Override
    public void creerCategoriesParDefaut(Utilisateur utilisateur) {
        for (String nom : CATEGORIES_DEFAUT) {
            dao.save(new Categorie(nom, utilisateur));
        }
    }
}