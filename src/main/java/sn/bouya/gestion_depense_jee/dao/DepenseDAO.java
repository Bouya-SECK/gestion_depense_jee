package sn.bouya.gestion_depense_jee.dao;

import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import sn.bouya.gestion_depense_jee.dao.impl.IDepenseDAO;
import sn.bouya.gestion_depense_jee.model.Depense;
import sn.bouya.gestion_depense_jee.util.JPAUtil;

import java.util.List;

public class DepenseDAO implements IDepenseDAO {

    @Override
    public List<Depense> findAll() {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        try {
            return em.createQuery(
                    "SELECT DISTINCT d FROM Depense d " +
                            "LEFT JOIN FETCH d.categorie " +
                            "LEFT JOIN FETCH d.utilisateur " +
                            "ORDER BY d.date DESC",
                    Depense.class
            ).getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public Depense findById(int id) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        try {
            TypedQuery<Depense> query = em.createQuery(
                    "SELECT d FROM Depense d " +
                            "LEFT JOIN FETCH d.categorie " +
                            "LEFT JOIN FETCH d.utilisateur " +
                            "WHERE d.id = :id",
                    Depense.class
            );
            query.setParameter("id", id);
            try {
                return query.getSingleResult();
            } catch (jakarta.persistence.NoResultException ex) {
                return null;
            }
        } finally {
            em.close();
        }
    }

    @Override
    public List<Depense> findByUtilisateur(int utilisateurId) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        try {
            TypedQuery<Depense> query = em.createQuery(
                    "SELECT d FROM Depense d " +
                            "LEFT JOIN FETCH d.categorie " +
                            "WHERE d.utilisateur.id = :id " +
                            "ORDER BY d.date DESC",
                    Depense.class
            );
            query.setParameter("id", utilisateurId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public void save(Depense d) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(d);
            em.getTransaction().commit();
        } catch (Exception ex) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw ex;
        } finally {
            em.close();
        }
    }

    @Override
    public void update(Depense d) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        try {
            em.getTransaction().begin();
            em.merge(d);
            em.getTransaction().commit();
        } catch (Exception ex) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw ex;
        } finally {
            em.close();
        }
    }

    @Override
    public void delete(int id) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        try {
            em.getTransaction().begin();
            Depense d = em.find(Depense.class, id);
            if (d != null) em.remove(d);
            em.getTransaction().commit();
        } catch (Exception ex) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw ex;
        } finally {
            em.close();
        }
    }
}