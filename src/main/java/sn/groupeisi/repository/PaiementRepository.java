package sn.groupeisi.repository;

import sn.groupeisi.database.JPAUtil;
import sn.groupeisi.model.Location;
import sn.groupeisi.model.Paiement;

import javax.persistence.EntityManager;
import java.util.List;

public class PaiementRepository {

    private EntityManager entityManager;

    public PaiementRepository() {
        this.entityManager = JPAUtil.getEntityManagerFactory().createEntityManager();
    }

    public void add(Paiement paiement) {
        entityManager.getTransaction().begin();
        entityManager.persist(paiement);
        entityManager.getTransaction().commit();
    }

    public void update(Paiement paiement) {
        entityManager.getTransaction().begin();
        entityManager.merge(paiement);
        entityManager.getTransaction().commit();
    }

    public void delete(int id) {
        entityManager.getTransaction().begin();
        Paiement paiement = getById(id);
        if (paiement != null) {
            entityManager.remove(paiement);
        }
        entityManager.getTransaction().commit();
    }

    public Paiement getById(int id) {
        return entityManager.find(Paiement.class, id);
    }



    public List<Paiement> getByLocataireId(int locataireId) {
        return entityManager.createQuery(
                        "SELECT p FROM Paiement p WHERE p.location.locataire.id = :locId",
                        Paiement.class
                )
                .setParameter("locId", locataireId)
                .getResultList();
    }



    public List<Paiement> getAll() {
        entityManager.getTransaction().begin();
        List<Paiement> paiements = entityManager.createQuery("FROM Paiement", Paiement.class).getResultList();
        entityManager.getTransaction().commit();
        return paiements;
    }

    public List<Paiement> getByProprietaireId(int proprietaireId) {
        return entityManager.createQuery(
                        "SELECT p FROM Paiement p " +
                                "WHERE p.location.unite.immeuble.proprietaire.id = :propId",
                        Paiement.class
                )
                .setParameter("propId", proprietaireId)
                .getResultList();
    }

}