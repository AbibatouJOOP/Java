package sn.groupeisi.repository;


import sn.groupeisi.database.JPAUtil;
import sn.groupeisi.model.Immeuble;
import sn.groupeisi.model.Utilisateur;

import javax.persistence.EntityManager;
import java.util.List;

public class ImmeubleRepository {

    private EntityManager entityManager;

    public ImmeubleRepository(){

        this.entityManager = JPAUtil.getEntityManagerFactory().createEntityManager();
    }

    public List<Immeuble> getByProprietaireId(int proprietaireId) {
        return entityManager.createQuery(
                        "SELECT i FROM Immeuble i WHERE i.proprietaire.id = :proprietaireId", Immeuble.class)
                .setParameter("proprietaireId", proprietaireId)
                .getResultList();
    }


    public void delete(int id) {
        entityManager.getTransaction().begin(); // start
        Immeuble immeuble = getById(id);
        entityManager.remove(immeuble);
        entityManager.getTransaction().commit(); // commit
    }

    public Immeuble getById(int id) {
        Immeuble immeuble = entityManager.find(Immeuble.class,id);
        return immeuble;
    }
    public void add(Immeuble immeuble) {
        entityManager.getTransaction().begin();
        entityManager.persist(immeuble);
        entityManager.getTransaction().commit();
    }

    public void update(Immeuble immeuble) {
        entityManager.getTransaction().begin();
        entityManager.merge(immeuble);
        entityManager.getTransaction().commit();
    }



    public List<Immeuble> getAll() {
        entityManager.getTransaction().begin();
        List<Immeuble> immeubles = entityManager.createQuery("FROM Immeuble ",Immeuble.class).getResultList();
        entityManager.getTransaction().commit();
        return immeubles;
    }
}
