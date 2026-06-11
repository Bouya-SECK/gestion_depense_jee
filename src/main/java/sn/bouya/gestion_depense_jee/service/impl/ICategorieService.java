package sn.bouya.gestion_depense_jee.service.impl;

import sn.bouya.gestion_depense_jee.model.Categorie;
import sn.bouya.gestion_depense_jee.model.Utilisateur;

import java.util.List;

public interface ICategorieService {
    List<Categorie> findByUtilisateur(int utilisateurId);
    Categorie findById(int id);
    void save(String nom, Utilisateur utilisateur);
    void update(int id, String nom);
    void delete(int id);
    void creerCategoriesParDefaut(Utilisateur utilisateur);
}