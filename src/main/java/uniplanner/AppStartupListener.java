package uniplanner;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

@WebListener
public class AppStartupListener implements ServletContextListener {

    public void contextInitialized(ServletContextEvent event) {
        DatabaseConnection.createTables();
    }

    public void contextDestroyed(ServletContextEvent event) {
    }
}

