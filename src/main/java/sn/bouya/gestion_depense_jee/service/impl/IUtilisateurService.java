package sn.bouya.gestion_depense_jee.service.impl;

import sn.bouya.gestion_depense_jee.model.Utilisateur;

public interface IUtilisateurService {
    // Dans IUtilisateurService.java et sa classe d'implémentation :
    void register(String nom, String email, String password, String devise, String photoProfil);
    Utilisateur login(String email, String password);
    void update(Utilisateur u);

    void updateProfile(Utilisateur u, String nom, String email, String devise);
    void deleteAccount(int id);
}