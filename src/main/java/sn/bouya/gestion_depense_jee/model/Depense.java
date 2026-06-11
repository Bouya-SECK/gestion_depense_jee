package sn.bouya.gestion_depense_jee.model;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "depense")
public class Depense {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(nullable = false)
    private double montant;

    @Column(nullable = false)
    private LocalDate date;

    @Column(nullable = false)
    private String description;

    @Column(nullable = true)
    private String lieu;

    @Column(nullable = true)
    private String moyenPaiement;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "utilisateur_id", nullable = false)
    private Utilisateur utilisateur;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "categorie_id", nullable = false)
    private Categorie categorie;

    public Depense() {}

    public Depense(double montant, LocalDate date, String description,
                   Utilisateur utilisateur, Categorie categorie) {
        this.montant      = montant;
        this.date         = date;
        this.description  = description;
        this.utilisateur  = utilisateur;
        this.categorie    = categorie;
    }

    public Integer getId()                          { return id; }
    public void setId(Integer id)                   { this.id = id; }

    public double getMontant()                      { return montant; }
    public void setMontant(double montant)          { this.montant = montant; }

    public LocalDate getDate()                      { return date; }
    public void setDate(LocalDate date)             { this.date = date; }

    public String getDescription()                          { return description; }
    public void setDescription(String description)          { this.description = description; }

    public String getLieu()                         { return lieu; }
    public void setLieu(String lieu)                { this.lieu = lieu; }

    public String getMoyenPaiement()                        { return moyenPaiement; }
    public void setMoyenPaiement(String moyenPaiement)      { this.moyenPaiement = moyenPaiement; }

    public Utilisateur getUtilisateur()                     { return utilisateur; }
    public void setUtilisateur(Utilisateur utilisateur)     { this.utilisateur = utilisateur; }

    public Categorie getCategorie()                         { return categorie; }
    public void setCategorie(Categorie categorie)           { this.categorie = categorie; }
}