package uniplanner;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

// Runs automatically when Tomcat deploys WAR
// Calls DatabaseConnection.createTables() so database is ready

@WebListener
public class AppStartupListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        System.out.println("UniPlanner starting up - initialising database...");
        DatabaseConnection.createTables();
        System.out.println("Database ready.");
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
    }
}
