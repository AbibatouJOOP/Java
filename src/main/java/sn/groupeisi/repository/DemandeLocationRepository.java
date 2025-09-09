package sn.groupeisi.repository;


import sn.groupeisi.database.JPAUtil;
import sn.groupeisi.model.Immeuble;
import sn.groupeisi.model.Utilisateur;

import javax.persistence.EntityManager;
import java.util.List;
import sn.groupeisi.model.DemandeLocation;

public class DemandeLocationRepository {
    private EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();

    public void add(DemandeLocation demande) {
        em.getTransaction().begin();
        em.persist(demande);
        em.getTransaction().commit();

    }

    public List<DemandeLocation> getAll() {
        List<DemandeLocation> list = em.createQuery("SELECT d FROM DemandeLocation d", DemandeLocation.class).getResultList();
        return list;
    }

    public List<DemandeLocation> getByLocataireId(int locataireId) {
        List<DemandeLocation> list = em.createQuery("SELECT d FROM DemandeLocation d WHERE d.locataire.id = :id", DemandeLocation.class)
                .setParameter("id", locataireId).getResultList();

        return list;
    }

    public List<DemandeLocation> getByProprietaireId(int proprietaireId) {
        List<DemandeLocation> list = em.createQuery(
                        "SELECT d FROM DemandeLocation d WHERE d.unite.immeuble.proprietaire.id = :id", DemandeLocation.class)
                .setParameter("id", proprietaireId).getResultList();

        return list;
    }

    public void updateStatut(int id, String statut) {
        em.getTransaction().begin();
        DemandeLocation d = em.find(DemandeLocation.class, id);
        if (d != null) {
            d.setStatut(statut);
            em.merge(d);
        }
        em.getTransaction().commit();

    }

    public void delete(int id) {
        em.getTransaction().begin();
        DemandeLocation d = em.find(DemandeLocation.class, id);
        if (d != null) {
            em.remove(d);
        }
        em.getTransaction().commit();

    }

    public DemandeLocation findByLocataireAndUnite(int locataireId, int uniteId) {
        List<DemandeLocation> list = em.createQuery(
                        "SELECT d FROM DemandeLocation d WHERE d.locataire.id = :locataireId AND d.unite.id = :uniteId",
                        DemandeLocation.class)
                .setParameter("locataireId", locataireId)
                .setParameter("uniteId", uniteId)
                .setMaxResults(1) // au cas où il y aurait plusieurs
                .getResultList();

        return list.isEmpty() ? null : list.get(0);
    }

}