package sn.bouya.gestion_depense_jee.service;

import sn.bouya.gestion_depense_jee.dao.impl.ICategorieDAO;
import sn.bouya.gestion_depense_jee.dao.impl.IDepenseDAO;
import sn.bouya.gestion_depense_jee.model.Categorie;
import sn.bouya.gestion_depense_jee.model.Depense;
import sn.bouya.gestion_depense_jee.model.Utilisateur;
import sn.bouya.gestion_depense_jee.service.impl.IDepenseService;
import sn.bouya.gestion_depense_jee.util.ValidationException;
import sn.bouya.gestion_depense_jee.util.ValidatorUtil;

import java.time.LocalDate;
import java.util.List;

public class DepenseService implements IDepenseService {

    private final IDepenseDAO    depenseDAO;
    private final ICategorieDAO  categorieDAO;

    public DepenseService(IDepenseDAO depenseDAO, ICategorieDAO categorieDAO) {
        this.depenseDAO   = depenseDAO;
        this.categorieDAO = categorieDAO;
    }

    @Override
    public List<Depense> findByUtilisateur(int utilisateurId) {
        return depenseDAO.findByUtilisateur(utilisateurId);
    }

    @Override
    public Depense findById(int id) {
        return depenseDAO.findById(id);
    }

    @Override
    public void save(String montantParam, String dateParam, String description,
                     String lieu, String moyenPaiement,
                     int categorieId, Utilisateur utilisateur) {

        ValidatorUtil v = new ValidatorUtil()
                .montant(montantParam)
                .date(dateParam)
                .required(description, "Description")
                .minLength(description, 1, "Description");

        if (v.hasErrors()) throw new ValidationException(v.getErrors());

        double    montant   = Double.parseDouble(montantParam);
        LocalDate date      = LocalDate.parse(dateParam);
        Categorie categorie = categorieDAO.findById(categorieId);

        if (categorie == null)
            throw new ValidationException("Catégorie non trouvée");

        Depense d = new Depense(montant, date, description, utilisateur, categorie);
        d.setLieu(lieu);
        d.setMoyenPaiement(moyenPaiement);

        depenseDAO.save(d);
    }

    @Override
    public void update(int id, String montantParam, String dateParam,
                       String description, String lieu,
                       String moyenPaiement, int categorieId) {

        ValidatorUtil v = new ValidatorUtil()
                .montant(montantParam)
                .date(dateParam)
                .required(description, "Description")
                .minLength(description, 1, "Description");

        if (v.hasErrors()) throw new ValidationException(v.getErrors());

        Depense d = depenseDAO.findById(id);
        if (d == null) throw new ValidationException("Dépense non trouvée");

        Categorie categorie = categorieDAO.findById(categorieId);
        if (categorie == null) throw new ValidationException("Catégorie non trouvée");

        d.setMontant(Double.parseDouble(montantParam));
        d.setDate(LocalDate.parse(dateParam));
        d.setDescription(description);
        d.setLieu(lieu);
        d.setMoyenPaiement(moyenPaiement);
        d.setCategorie(categorie);

        depenseDAO.update(d);
    }

    @Override
    public void delete(int id) {
        Depense d = depenseDAO.findById(id);
        if (d == null) throw new ValidationException("Dépense non trouvée");
        depenseDAO.delete(id);
    }
}