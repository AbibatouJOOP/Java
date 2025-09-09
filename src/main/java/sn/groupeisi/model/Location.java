package sn.groupeisi.model;

import lombok.*;

import javax.persistence.*;
import java.util.Date;
import java.util.List;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
@RequiredArgsConstructor
@Entity
@Table(name="location")
public class Location {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    @NonNull
    private Date dateDebut;
    @NonNull
    private Date dateFin;
    @ManyToOne
    @JoinColumn(name = "locataire_id")
    @ToString.Exclude
    private Locataire locataire;
    @ManyToOne
    @JoinColumn(name = "unite_id")
    @ToString.Exclude
    private UniteDeLocation unite;
    @OneToMany(mappedBy = "location")
    @ToString.Exclude
    private List<Paiement> paiements;

    public Location(Date dateDebut, Date dateFin, Locataire locataire, UniteDeLocation unite) {
        this.dateDebut = dateDebut;
        this.dateFin = dateFin;
        this.locataire = locataire;
        this.unite = unite;
    }

}
