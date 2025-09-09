package sn.groupeisi.model;

import lombok.*;

import javax.persistence.*;
import java.util.ArrayList;
import java.util.List;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
@RequiredArgsConstructor
@Entity
@Table(name="immeuble")
public class Immeuble {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @NonNull
    private String nom;
    @NonNull
    private String adresse;
    @NonNull
    private String description;
    @ElementCollection
    @CollectionTable(name = "immeuble_equipements", joinColumns = @JoinColumn(name = "immeuble_id"))
    @Column(name = "equipement")
    private List<String> equipements = new ArrayList<>();
    @OneToMany(mappedBy = "immeuble", cascade = CascadeType.ALL)
    private List<UniteDeLocation> unites;
    @ManyToOne
    @JoinColumn(name = "utilisateur_id")
    private Utilisateur proprietaire;


    public Immeuble(String nom, String adresse, String description, List<String> equipements, Utilisateur proprietaire) {
        this.nom = nom;
        this.adresse = adresse;
        this.description = description;
        this.equipements = (equipements != null) ? equipements : new ArrayList<>();
        this.proprietaire = proprietaire;
    }

}
