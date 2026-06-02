package dao;
import modelo.Pregunta;
import util.Conexion;
import java.sql.*;
import java.util.*;

public class PreguntaDAO {

    /**
     * Trae preguntas por SUBCATEGORÍA específica (cabeza, extremidades, torso, etc.)
     * Solo preguntas de ese tema — nada mezclado
     */
    public List<Pregunta> porSubcategoria(String subcategoria) {
        List<Pregunta> lista = new ArrayList<>();
        String sql = "SELECT * FROM preguntas_quiz " +
                     "WHERE subcategoria = ? AND activa = true " +
                     "ORDER BY RANDOM() LIMIT 10";
        try (Connection c = Conexion.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, subcategoria);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) lista.add(mapear(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return lista;
    }

    /**
     * Trae preguntas por CATEGORÍA general (1, 2 o 3)
     * Para cuando no se especifica subcategoría
     */
    public List<Pregunta> porCategoria(int categoriaId) {
        List<Pregunta> lista = new ArrayList<>();
        String sql = "SELECT * FROM preguntas_quiz " +
                     "WHERE categoria_id = ? AND activa = true " +
                     "ORDER BY RANDOM() LIMIT 10";
        try (Connection c = Conexion.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, categoriaId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) lista.add(mapear(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return lista;
    }

    private Pregunta mapear(ResultSet rs) throws SQLException {
        Pregunta p = new Pregunta();
        p.setId(rs.getInt("id"));
        p.setCategoriaId(rs.getInt("categoria_id"));
        p.setPregunta(rs.getString("pregunta"));
        p.setOpcionA(rs.getString("opcion_a"));
        p.setOpcionB(rs.getString("opcion_b"));
        p.setOpcionC(rs.getString("opcion_c"));
        p.setOpcionD(rs.getString("opcion_d"));
        p.setCorrecta(rs.getInt("correcta"));
        p.setExplicacion(rs.getString("explicacion"));
        p.setImagenUrl(rs.getString("imagen_url"));
        return p;
    }
}