package sn.groupeisi.repository;

import sn.groupeisi.database.JPAUtil;
import sn.groupeisi.model.Utilisateur;

import javax.persistence.EntityManager;
import java.util.List;

public class UtilisateurRepository {

    private EntityManager entityManager;

    public UtilisateurRepository(){

        this.entityManager = JPAUtil.getEntityManagerFactory().createEntityManager();
    }

    public List<Utilisateur> getAllProprietaires() {
        return entityManager
                .createQuery("SELECT u FROM Utilisateur u WHERE u.role = :role", Utilisateur.class)
                .setParameter("role", "PROPRIETAIRE")
                .getResultList();
    }
    public void delete(int id) {
        entityManager.getTransaction().begin(); // start
        Utilisateur utilisateur = getById(id);
        entityManager.remove(utilisateur);
        entityManager.getTransaction().commit(); // commit
    }

    public Utilisateur getById(int id) {
        Utilisateur utilisateur = entityManager.find(Utilisateur.class,id);
        return utilisateur;
    }
    public void add(Utilisateur utilisateur) {
        entityManager.getTransaction().begin();
        entityManager.persist(utilisateur);
        entityManager.getTransaction().commit();
    }

    public void update(Utilisateur utilisateur) {
        entityManager.getTransaction().begin();
        entityManager.merge(utilisateur);
        entityManager.getTransaction().commit();
    }



    public List<Utilisateur> getAll() {
        entityManager.getTransaction().begin();
        List<Utilisateur> utilisateurs = entityManager.createQuery("FROM Utilisateur ", Utilisateur.class).getResultList();
        entityManager.getTransaction().commit();
        return utilisateurs;
    }
}
