package sn.bouya.gestion_depense_jee.dao;

import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import sn.bouya.gestion_depense_jee.dao.impl.ICategorieDAO;
import sn.bouya.gestion_depense_jee.model.Categorie;
import sn.bouya.gestion_depense_jee.util.JPAUtil;

import java.util.List;

public class CategorieDAO implements ICategorieDAO {

    @Override
    public List<Categorie> findAll() {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        try {
            return em.createQuery(
                    "SELECT c FROM Categorie c",
                    Categorie.class
            ).getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public Categorie findById(int id) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        try {
            return em.find(Categorie.class, id);
        } finally {
            em.close();
        }
    }

    @Override
    public List<Categorie> findByUtilisateur(int utilisateurId) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        try {
            TypedQuery<Categorie> query = em.createQuery(
                    "SELECT c FROM Categorie c " +
                            "WHERE c.utilisateur.id = :id " +
                            "ORDER BY c.nom ASC",
                    Categorie.class
            );
            query.setParameter("id", utilisateurId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public void save(Categorie c) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(c);
            em.getTransaction().commit();
        } catch (Exception ex) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw ex;
        } finally {
            em.close();
        }
    }

    @Override
    public void update(Categorie c) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        try {
            em.getTransaction().begin();
            em.merge(c);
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
            Categorie c = em.find(Categorie.class, id);
            if (c != null) em.remove(c);
            em.getTransaction().commit();
        } catch (Exception ex) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw ex;
        } finally {
            em.close();
        }
    }
}