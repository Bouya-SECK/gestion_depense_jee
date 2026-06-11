package sn.bouya.gestion_depense_jee.service.impl;

import sn.bouya.gestion_depense_jee.model.Depense;
import sn.bouya.gestion_depense_jee.model.Utilisateur;

import java.util.List;

public interface IDepenseService {
    List<Depense> findByUtilisateur(int utilisateurId);
    Depense findById(int id);
    void save(String montant, String date, String description,
              String lieu, String moyenPaiement,
              int categorieId, Utilisateur utilisateur);
    void update(int id, String montant, String date, String description,
                String lieu, String moyenPaiement, int categorieId);
    void delete(int id);
}