package sn.bouya.gestion_depense_jee.dao.impl;

import sn.bouya.gestion_depense_jee.model.Categorie;
import java.util.List;

public interface ICategorieDAO {
    List<Categorie> findAll();
    Categorie findById(int id);
    List<Categorie> findByUtilisateur(int utilisateurId);
    void save(Categorie c);
    void update(Categorie c);
    void delete(int id);
}