package sn.groupeisi.repository;

public class UniteDeLocationRepository {

    /*private EntityManager entityManager;

    public UniteDeLocationRepository(){

        this.entityManager = JPAUtil.getEntityManagerFactory().createEntityManager();
    }

    public void delete(int id) {
        entityManager.getTransaction().begin(); // start
        Personne personne = getById(id);
        entityManager.remove(personne);
        entityManager.getTransaction().commit(); // commit
    }

    public Personne getById(int id) {
        Personne personne = entityManager.find(Personne.class,id);
        return personne;
    }
    public void add(Personne personne) {
        entityManager.getTransaction().begin();
        entityManager.persist(personne);
        entityManager.getTransaction().commit();
    }

    public void update(Personne personne) {
        entityManager.getTransaction().begin();
        entityManager.merge(personne);
        entityManager.getTransaction().commit();
    }



    public List<Personne> getAll() {
        entityManager.getTransaction().begin();
        List<Personne> personnes = entityManager.createQuery("FROM Personne ",Personne.class).getResultList();
        entityManager.getTransaction().commit();
        return personnes;
    }*/
}
