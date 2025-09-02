package sn.groupeisi.repository;

import sn.groupeisi.database.JPAUtil;
import sn.groupeisi.model.Locataire;

import javax.persistence.EntityManager;
import java.util.List;

public class LocataireRepository {
    private EntityManager entityManager;

    public LocataireRepository(){

        this.entityManager = JPAUtil.getEntityManagerFactory().createEntityManager();
    }

    public void delete(int id) {
        entityManager.getTransaction().begin(); // start
        Locataire locataire = getById(id);
        if (locataire != null) {
            entityManager.remove(locataire);
        }
        entityManager.getTransaction().commit();
    }

    public Locataire getById(int id) {
        Locataire locataire = entityManager.find(Locataire.class,id);
        return locataire;
    }
    public void add(Locataire locataire) {
        entityManager.getTransaction().begin();
        entityManager.persist(locataire);
        entityManager.getTransaction().commit();
    }

    public void update(Locataire locataire) {
        entityManager.getTransaction().begin();
        entityManager.merge(locataire);
        entityManager.getTransaction().commit();
    }



    public List<Locataire> getAll() {
        entityManager.getTransaction().begin();
        List<Locataire> locataires = entityManager.createQuery("FROM Locataire ",Locataire.class).getResultList();
        entityManager.getTransaction().commit();
        return locataires;
    }
}
