package sn.groupeisi.database;

import java.sql.Connection;
import java.sql.DriverManager;

public class Bd {

    private final String server= "127.0.0.1";
    private final String username = "postgres";
    private final String password = "passer";
    private final String bd = "gestionLocation";
    private final String url = ""
            + "jdbc:postgresql://"+server+":5432/"+bd;
    private Connection conn;
    public Connection getConnection(){
        try {
            Class.forName("org.postgresql.Driver");
            conn= DriverManager.getConnection(url, username, password);
            System.out.println("Connecté");
        } catch (Exception ex) {
            conn=null;
            System.out.print("Erreur");
        }
        return conn;
    }
}
