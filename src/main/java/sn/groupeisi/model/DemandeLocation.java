package sn.groupeisi.model;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import sn.groupeisi.model.UniteDeLocation;
import sn.groupeisi.model.Utilisateur;

import javax.persistence.*;
import java.util.Date;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
@Entity
@Table(name="demandeLocation")
public class DemandeLocation {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @ManyToOne
    private Utilisateur locataire;

    @ManyToOne
    private UniteDeLocation unite;

    private Date dateDemande;

    private String statut;
}
