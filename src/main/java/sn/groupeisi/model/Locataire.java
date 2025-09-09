package sn.groupeisi.model;

import lombok.*;

import javax.persistence.*;
import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
@RequiredArgsConstructor
@Entity
@Table(name="locataire")
public class Locataire extends Utilisateur{


    @NonNull
    private String adresse;
    @NonNull
    private String telephone;

    @OneToMany(mappedBy = "locataire")
    @ToString.Exclude
    private List<Location> contrats;
    public Locataire(String nomComplet, String email, String password, String role, String adresse, String telephone) {
        super(nomComplet, email, password, role);
        this.adresse = adresse;
        this.telephone = telephone;
    }
}
