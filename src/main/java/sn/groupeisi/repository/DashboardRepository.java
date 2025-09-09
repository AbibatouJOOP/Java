package sn.groupeisi.repository;

import sn.groupeisi.database.JPAUtil;
import sn.groupeisi.model.Utilisateur;

import javax.persistence.EntityManager;
import java.util.List;

public class DashboardRepository {

    private EntityManager getEntityManager() {
        return JPAUtil.getEntityManagerFactory().createEntityManager();
    }

    // ===== ADMIN DASHBOARD =====

    public long getTotalImmeubles() {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(i) FROM Immeuble i", Long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    public long getTotalUnites() {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(u) FROM UniteDeLocation u", Long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    public long getTotalUtilisateurs() {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(u) FROM Utilisateur u", Long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    public long getTotalLocataires() {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(l) FROM Locataire l", Long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    public long getTotalLocations() {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(l) FROM Location l", Long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    public long getTotalPaiements() {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(p) FROM Paiement p", Long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    public long getTotalDemandes() {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(d) FROM DemandeLocation d", Long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    // ===== PROPRIETAIRE DASHBOARD =====

    public long getImmeublesByProprietaire(int proprietaireId) {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery(
                            "SELECT COUNT(i) FROM Immeuble i WHERE i.proprietaire.id = :propId", Long.class)
                    .setParameter("propId", proprietaireId)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    public long getUnitesByProprietaire(int proprietaireId) {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery(
                            "SELECT COUNT(u) FROM UniteDeLocation u WHERE u.immeuble.proprietaire.id = :propId", Long.class)
                    .setParameter("propId", proprietaireId)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    public long getLocationsByProprietaire(int proprietaireId) {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery(
                            "SELECT COUNT(l) FROM Location l WHERE l.unite.immeuble.proprietaire.id = :propId", Long.class)
                    .setParameter("propId", proprietaireId)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    public long getPaiementsByProprietaire(int proprietaireId) {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery(
                            "SELECT COUNT(p) FROM Paiement p WHERE p.location.unite.immeuble.proprietaire.id = :propId", Long.class)
                    .setParameter("propId", proprietaireId)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    public long getDemandesByProprietaire(int proprietaireId) {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery(
                            "SELECT COUNT(d) FROM DemandeLocation d WHERE d.unite.immeuble.proprietaire.id = :propId", Long.class)
                    .setParameter("propId", proprietaireId)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    // ===== LOCATAIRE DASHBOARD =====

    public long getLocationsByLocataire(int locataireId) {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery(
                            "SELECT COUNT(l) FROM Location l WHERE l.locataire.id = :locId", Long.class)
                    .setParameter("locId", locataireId)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    public long getPaiementsByLocataire(int locataireId) {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery(
                            "SELECT COUNT(p) FROM Paiement p WHERE p.location.locataire.id = :locId", Long.class)
                    .setParameter("locId", locataireId)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    public long getDemandesByLocataire(int locataireId) {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery(
                            "SELECT COUNT(d) FROM DemandeLocation d WHERE d.locataire.id = :locId", Long.class)
                    .setParameter("locId", locataireId)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    public long getUnitesDisponibles() {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery(
                            "SELECT COUNT(u) FROM UniteDeLocation u WHERE u.disponibilite = true", Long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    // ===== STATISTIQUES FINANCIÈRES =====

    public Double getRevenuTotalProprietaire(int proprietaireId) {
        EntityManager em = getEntityManager();
        try {
            Double result = em.createQuery(
                            "SELECT SUM(p.montantPayer) FROM Paiement p WHERE p.location.unite.immeuble.proprietaire.id = :propId", Double.class)
                    .setParameter("propId", proprietaireId)
                    .getSingleResult();
            return result != null ? result : 0.0;
        } finally {
            em.close();
        }
    }

    public Double getRevenuTotalGeneral() {
        EntityManager em = getEntityManager();
        try {
            Double result = em.createQuery(
                            "SELECT SUM(p.montantPayer) FROM Paiement p", Double.class)
                    .getSingleResult();
            return result != null ? result : 0.0;
        } finally {
            em.close();
        }
    }

    public Double getMontantPayeParLocataire(int locataireId) {
        EntityManager em = getEntityManager();
        try {
            Double result = em.createQuery(
                            "SELECT SUM(p.montantPayer) FROM Paiement p WHERE p.location.locataire.id = :locId", Double.class)
                    .setParameter("locId", locataireId)
                    .getSingleResult();
            return result != null ? result : 0.0;
        } finally {
            em.close();
        }
    }

    // ===== STATISTIQUES SUPPLÉMENTAIRES =====

    public long getLocationsActives() {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery(
                            "SELECT COUNT(l) FROM Location l WHERE l.dateFin >= CURRENT_DATE", Long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    public long getLocationsExpires() {
        EntityManager em = getEntityManager();
        try {
            List<Long> result = em.createQuery(
                            "SELECT COUNT(l) FROM Location l WHERE l.dateFin < CURRENT_DATE", Long.class)
                    .getResultList();
            return result.isEmpty() ? 0L : result.get(0);
        } finally {
            em.close();
        }
    }

    public long getDemandesPendantes() {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery(
                            "SELECT COUNT(d) FROM DemandeLocation d WHERE d.statut = 'EN_ATTENTE'", Long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    public long getDemandesAcceptees() {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery(
                            "SELECT COUNT(d) FROM DemandeLocation d WHERE d.statut = 'ACCEPTEE'", Long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    public long getDemandesRejetees() {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery(
                            "SELECT COUNT(d) FROM DemandeLocation d WHERE d.statut = 'REJETEE'", Long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }
}