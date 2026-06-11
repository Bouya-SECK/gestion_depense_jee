package sn.bouya.gestion_depense_jee.dao.impl;

import sn.bouya.gestion_depense_jee.model.Utilisateur;

public interface IUtilisateurDAO {

    Utilisateur findByEmail(String email);
    void save(Utilisateur u);
    void update(Utilisateur u);
    void delete(int id);
}
