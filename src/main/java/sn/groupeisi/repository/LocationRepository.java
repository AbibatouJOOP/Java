package sn.groupeisi.repository;

import sn.groupeisi.database.JPAUtil;
import sn.groupeisi.model.Location;
import sn.groupeisi.model.UniteDeLocation;

import javax.persistence.EntityManager;
import javax.servlet.http.HttpServlet;
import java.util.Date;
import java.util.List;

public class LocationRepository {

    private EntityManager entityManager;

    public LocationRepository() {
        this.entityManager = JPAUtil.getEntityManagerFactory().createEntityManager();
    }

    // Ajouter une location
    public void add(Location location) {
        entityManager.getTransaction().begin();
        entityManager.persist(location);
        entityManager.getTransaction().commit();
    }

    // Mettre à jour une location
    public void update(Location location) {
        entityManager.getTransaction().begin();
        entityManager.merge(location);
        entityManager.getTransaction().commit();
    }

    // Supprimer une location
    public void delete(int id) {
        entityManager.getTransaction().begin();
        Location location = getById(id);
        if (location != null) {
            entityManager.remove(location);
        }
        entityManager.getTransaction().commit();
    }

    // Récupérer une location par ID
    public Location getById(int id) {
        return entityManager.find(Location.class, id);
    }

    // Récupérer toutes les locations
    public List<Location> getAll() {
        entityManager.getTransaction().begin();
        List<Location> locations = entityManager
                .createQuery("FROM Location", Location.class)
                .getResultList();
        entityManager.getTransaction().commit();
        return locations;
    }

    public List<Location> getByLocataireId(int locataireId) {
        return entityManager.createQuery(
                        "SELECT l FROM Location l WHERE l.locataire.id = :locId",
                        Location.class
                )
                .setParameter("locId", locataireId)
                .getResultList();
    }



    // Vérifier la disponibilité de l'unité (évite les chevauchements)
    public boolean isUniteDisponible(int uniteId, Date dateDebut, Date dateFin, Integer locationId) {
        String jpql = "SELECT COUNT(l) FROM Location l " +
                "WHERE l.unite.id = :uniteId " +
                "AND (l.dateDebut <= :dateFin AND l.dateFin >= :dateDebut)";

        if (locationId != null) {
            jpql += " AND l.id <> :locationId";
        }

        var query = entityManager.createQuery(jpql, Long.class)
                .setParameter("uniteId", uniteId)
                .setParameter("dateDebut", dateDebut)
                .setParameter("dateFin", dateFin);

        if (locationId != null) {
            query.setParameter("locationId", locationId);
        }

        Long count = query.getSingleResult();
        return count == 0;
    }

    public List<Location> getByProprietaireId(int proprietaireId) {
        return entityManager.createQuery(
                        "SELECT l FROM Location l WHERE l.unite.immeuble.proprietaire.id = :propId",
                        Location.class
                )
                .setParameter("propId", proprietaireId)
                .getResultList();
    }

    public List<Location> getByUniteId(int uniteId) {
        return entityManager.createQuery(
                        "SELECT l FROM Location l WHERE l.unite.id = :uniteId",
                        Location.class
                )
                .setParameter("uniteId", uniteId)
                .getResultList();
    }

    public void libererUnitesExpirees() {
        entityManager.getTransaction().begin();
        List<Location> expirees = entityManager.createQuery(
                "SELECT l FROM Location l WHERE l.dateFin < CURRENT_DATE", Location.class
        ).getResultList();

        for (Location l : expirees) {
            UniteDeLocation unite = l.getUnite();
            if (unite != null && !unite.isDisponibilite()) {
                unite.setDisponibilite(true);
                entityManager.merge(unite);
            }
        }
        entityManager.getTransaction().commit();
    }



}