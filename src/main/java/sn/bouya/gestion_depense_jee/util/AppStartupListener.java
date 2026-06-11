package sn.bouya.gestion_depense_jee.util;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

@WebListener
public class AppStartupListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        // Appelé au DÉMARRAGE de Tomcat
        System.out.println(" Démarrage — Initialisation JPA...");
        JPAUtil.getEntityManagerFactory();
        System.out.println(" JPA initialisé — tables créées");
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        // Appelé à l'ARRÊT de Tomcat
        System.out.println(" Arrêt — Fermeture JPA...");
        JPAUtil.close();
        System.out.println(" JPA fermé");
    }
}