package sn.groupeisi.model;

import lombok.*;

import javax.persistence.*;
import java.util.Date;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
@RequiredArgsConstructor
@Entity
@Table(name="paiement")
public class Paiement {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    @NonNull
    private float montantPayer;
    @NonNull
    private Date datePaiement;
    @NonNull
    private String statut;
    @ManyToOne
    @JoinColumn(name = "location_id")
    private Location location;

    public Paiement(float montantPayer, Date datePaiement, String statut, Location location) {
        this.montantPayer = montantPayer;
        this.datePaiement = datePaiement;
        this.statut = statut;
        this.location = location;
    }

}
