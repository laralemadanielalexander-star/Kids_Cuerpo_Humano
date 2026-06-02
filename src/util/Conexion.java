package util;
import java.sql.*;

public class Conexion {
    // ── CASA ── descomenta esta línea
    private static final String URL  = "jdbc:postgresql://localhost:5432/cuerpohumano_db";
    private static final String USER = "postgres";   // tu usuario local de PostgreSQL
    private static final String PASS = "admin";   // tu clave local de PostgreSQL

    // ── UNIVERSIDAD ── cuando vayas a la U, comenta la de arriba y descomenta estas:
    // private static final String URL  = "jdbc:postgresql://172.17.42.121:5432/cuerpohumano_db";
    // private static final String USER = "alumno";
    // private static final String PASS = "1234";

    static {
        try { Class.forName("org.postgresql.Driver"); }
        catch(ClassNotFoundException e){ e.printStackTrace(); }
    }

    public static Connection get() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASS);
    }
}