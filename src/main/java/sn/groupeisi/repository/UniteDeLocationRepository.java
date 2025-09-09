package sn.groupeisi.repository;

import sn.groupeisi.database.JPAUtil;
import sn.groupeisi.model.UniteDeLocation;

import javax.persistence.EntityManager;
import java.util.List;

public class UniteDeLocationRepository {

    private EntityManager entityManager;

    public UniteDeLocationRepository() {
        this.entityManager = JPAUtil.getEntityManagerFactory().createEntityManager();
    }

    public void add(UniteDeLocation unite) {
        entityManager.getTransaction().begin();
        entityManager.persist(unite);
        entityManager.getTransaction().commit();
    }

    public void update(UniteDeLocation unite) {
        entityManager.getTransaction().begin();
        entityManager.merge(unite);
        entityManager.getTransaction().commit();
    }

    public void delete(int id) {
        entityManager.getTransaction().begin();
        UniteDeLocation unite = getById(id);
        if (unite != null) {
            entityManager.remove(unite);
        }
        entityManager.getTransaction().commit();
    }

    public UniteDeLocation getById(int id) {
        return entityManager.find(UniteDeLocation.class, id);
    }

    public List<UniteDeLocation> getByProprietaireId(int proprietaireId) {
        return entityManager.createQuery(
                "SELECT u FROM UniteDeLocation u WHERE u.immeuble.proprietaire.id = :propId", UniteDeLocation.class)
                .setParameter("propId", proprietaireId)
                .getResultList();
    }

    public List<UniteDeLocation> getDisponibles() {
        String jpql = "SELECT u FROM UniteDeLocation u " +
                "WHERE u.disponibilite = true " +
                "OR u.id NOT IN (" +
                "   SELECT l.unite.id FROM Location l " +
                "   WHERE l.dateFin >= CURRENT_DATE" +
                ")";
        return entityManager.createQuery(jpql, UniteDeLocation.class).getResultList();
    }


    public List<UniteDeLocation> getAll() {
        entityManager.getTransaction().begin();
        List<UniteDeLocation> unites = entityManager.createQuery(
                        "SELECT u FROM UniteDeLocation u LEFT JOIN FETCH u.immeuble", UniteDeLocation.class)
                .getResultList();
        entityManager.getTransaction().commit();
        return unites;
    }

    public List<UniteDeLocation> getByImmeubleId(int immeubleId) {
        entityManager.getTransaction().begin();
        List<UniteDeLocation> unites = entityManager.createQuery(
                        "SELECT u FROM UniteDeLocation u WHERE u.immeuble.id = :id", UniteDeLocation.class)
                .setParameter("id", immeubleId)
                .getResultList();
        entityManager.getTransaction().commit();
        return unites;
    }

    // Mettre une unité en "occupée"
    public void rendreIndisponible(int uniteId) {
        entityManager.getTransaction().begin();
        UniteDeLocation unite = entityManager.find(UniteDeLocation.class, uniteId);
        if (unite != null) {
            unite.setDisponibilite(false);
            entityManager.merge(unite);
        }
        entityManager.getTransaction().commit();
    }

    // Libérer une unité (disponible = true)
    public void rendreDisponible(int uniteId) {
        entityManager.getTransaction().begin();
        UniteDeLocation unite = entityManager.find(UniteDeLocation.class, uniteId);
        if (unite != null) {
            unite.setDisponibilite(true);
            entityManager.merge(unite);
        }
        entityManager.getTransaction().commit();
    }

}