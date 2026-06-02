package dao;
import util.Conexion;
import java.sql.*;

public class ProgresoDAO {

    // Puntos máximos esperados para llegar al 100%
    // 12 subcategorías x 10 preguntas x 10 pts = 1200 pts máximo
    private static final int MAX_PUNTOS = 1200;

    /**
     * Porcentaje GENERAL basado en puntos acumulados.
     * Cada quiz que completa sube el porcentaje.
     * 0 puntos = 0%  |  1200 puntos = 100%
     */
    public int getPorcentaje(int usuarioId) {
        int puntos = getTotalPuntos(usuarioId);
        int pct = (puntos * 100) / MAX_PUNTOS;
        return Math.min(100, pct);
    }

    /**
     * Porcentaje por CATEGORÍA basado en puntos de esa categoría.
     * Cat 1: max 400 pts (4 subcategorías x 100 pts)
     * Cat 2: max 300 pts (3 subcategorías x 100 pts)
     * Cat 3: max 500 pts (5 subcategorías x 100 pts)
     */
    public int getPorcentajeCategoria(int usuarioId, int categoriaId) {
        int[] maxPorCat = {0, 400, 300, 500};
        int max = categoriaId <= 3 ? maxPorCat[categoriaId] : 100;

        String sql = "SELECT COALESCE(SUM(puntos), 0) FROM puntajes " +
                     "WHERE usuario_id = ? AND categoria_id = ?";
        try (Connection c = Conexion.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, usuarioId);
            ps.setInt(2, categoriaId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                int puntos = rs.getInt(1);
                return Math.min(100, (puntos * 100) / max);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    /**
     * Total de puntos del usuario
     */
    public int getTotalPuntos(int usuarioId) {
        String sql = "SELECT COALESCE(SUM(puntos), 0) FROM puntajes WHERE usuario_id = ?";
        try (Connection c = Conexion.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, usuarioId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }
}