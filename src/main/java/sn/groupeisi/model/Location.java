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
    private Locataire locataire;
    @ManyToOne
    @JoinColumn(name = "unite_id")
    private UniteDeLocation unite;
    @OneToMany(mappedBy = "location")
    private List<Paiement> paiements;
}
