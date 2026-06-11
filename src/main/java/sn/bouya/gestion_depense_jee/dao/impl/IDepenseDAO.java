package sn.bouya.gestion_depense_jee.dao.impl;

import sn.bouya.gestion_depense_jee.model.Depense;
import java.util.List;

public interface IDepenseDAO {
    List<Depense> findAll();
    Depense findById(int id);
    List<Depense> findByUtilisateur(int utilisateurId);
    void save(Depense d);
    void update(Depense d);
    void delete(int id);
}