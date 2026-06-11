package sn.bouya.gestion_depense_jee.model;

import jakarta.persistence.*;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "categorie")
public class Categorie {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(nullable = false)
    private String nom;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "utilisateur_id", nullable = false)
    private Utilisateur utilisateur;

    @OneToMany(mappedBy = "categorie",
            cascade = CascadeType.ALL,
            orphanRemoval = true,
            fetch = FetchType.LAZY)
    private List<Depense> depenses = new ArrayList<>();

    public Categorie() {}

    public Categorie(String nom, Utilisateur utilisateur) {
        this.nom          = nom;
        this.utilisateur  = utilisateur;
    }

    public Integer getId()                          { return id; }
    public void setId(Integer id)                   { this.id = id; }

    public String getNom()                          { return nom; }
    public void setNom(String nom)                  { this.nom = nom; }

    public Utilisateur getUtilisateur()                     { return utilisateur; }
    public void setUtilisateur(Utilisateur utilisateur)     { this.utilisateur = utilisateur; }

    public List<Depense> getDepenses()              { return depenses; }
    public void setDepenses(List<Depense> d)        { this.depenses = d; }
}