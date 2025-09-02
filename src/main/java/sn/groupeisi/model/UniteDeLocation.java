package sn.groupeisi.model;


import lombok.*;

import javax.persistence.*;
import java.util.List;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
@RequiredArgsConstructor
@Entity
@Table(name="uniteDeLocation")
public class UniteDeLocation {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    @NonNull
    private String numero;
    @NonNull
    private int nombrePieces;
    @NonNull
    private double  superficie;
    @NonNull
    private double  loyerMensuel;
    @ManyToOne
    @JoinColumn(name = "immeuble_id")
    private Immeuble immeuble;
    @OneToMany(mappedBy = "unite")
    private List<Location> contrats;

}
