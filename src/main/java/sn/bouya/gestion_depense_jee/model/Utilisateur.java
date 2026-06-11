package sn.bouya.gestion_depense_jee.model;

import jakarta.persistence.*;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "utilisateur")
public class Utilisateur {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(nullable = false)
    private String nom;

    @Column(nullable = false, unique = true)
    private String email;

    @Column(nullable = false)
    private String password;

    @Column(nullable = false)
    private String devise = "CFA";

    // Nouveau champ pour stocker le nom ou le chemin de la photo de profil
    @Column(name = "photo_profil", nullable = true)
    private String photoProfil;

    @OneToMany(mappedBy = "utilisateur",
            cascade = CascadeType.ALL,
            orphanRemoval = true,
            fetch = FetchType.LAZY)
    private List<Categorie> categories = new ArrayList<>();

    @OneToMany(mappedBy = "utilisateur",
            cascade = CascadeType.ALL,
            orphanRemoval = true,
            fetch = FetchType.LAZY)
    private List<Depense> depenses = new ArrayList<>();

    public Utilisateur() {}

    public Utilisateur(String nom, String email, String password) {
        this.nom      = nom;
        this.email    = email;
        this.password = password;
    }

    // Constructeur étendu (optionnel, utile si tu crées un utilisateur avec une photo par défaut)
    public Utilisateur(String nom, String email, String password, String photoProfil) {
        this.nom         = nom;
        this.email       = email;
        this.password    = password;
        this.photoProfil = photoProfil;
    }

    public Integer getId()                      { return id; }
    public void setId(Integer id)               { this.id = id; }

    public String getNom()                      { return nom; }
    public void setNom(String nom)              { this.nom = nom; }

    public String getEmail()                    { return email; }
    public void setEmail(String email)          { this.email = email; }

    public String getPassword()                 { return password; }
    public void setPassword(String password)    { this.password = password; }

    public String getDevise()                   { return devise; }
    public void setDevise(String devise)        { this.devise = devise; }

    // Getter et Setter pour la photo de profil
    public String getPhotoProfil()              { return photoProfil; }
    public void setPhotoProfil(String photoProfil) { this.photoProfil = photoProfil; }

    public List<Categorie> getCategories()              { return categories; }
    public void setCategories(List<Categorie> c)        { this.categories = c; }

    public List<Depense> getDepenses()                  { return depenses; }
    public void setDepenses(List<Depense> d)            { this.depenses = d; }
}