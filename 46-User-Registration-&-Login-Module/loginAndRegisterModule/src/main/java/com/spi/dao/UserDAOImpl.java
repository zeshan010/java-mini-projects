package com.spi.dao;

import com.spi.entity.User;
import com.spi.util.HibernateUtil;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;

public class UserDAOImpl implements UserDAO {

	// DATA INSERT OPERATION
	@Override
	public void saveUser(User user) {
		EntityManager em = HibernateUtil.getEntityManagerFactory().createEntityManager();
		EntityTransaction trx = em.getTransaction();

		try {
			trx.begin();
			em.persist(user);
			trx.commit();
			System.out.println("User Data Inserted Successfully!!!");
		} catch (Exception ex) {
			if (trx.isActive())
				trx.rollback();
			throw ex;
		} finally {
			em.close();
		}
	}

	
	// DATA FIND OPERATION
	@Override
	public User getUserByEmail(String email) {
		EntityManager em = HibernateUtil.getEntityManagerFactory().createEntityManager();
		try {
			return em.createQuery("Select u From User u Where u.userEmail :email", User.class)
					.setParameter("email", email).getResultStream().findFirst().orElse(null);
		} finally {
			em.close();
		}
	}
}
