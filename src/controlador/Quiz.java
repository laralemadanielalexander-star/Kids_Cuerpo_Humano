package controlador;
import dao.BitacoraDAO;
import util.Conexion;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.*;
import java.sql.*;

public class Quiz extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest q, HttpServletResponse r)
            throws ServletException, IOException {

        r.setContentType("application/json;charset=UTF-8");
        q.setCharacterEncoding("UTF-8");
        PrintWriter out = r.getWriter();

        HttpSession s = q.getSession(false);
        if(s == null || s.getAttribute("usuarioId") == null){
            out.print("{\"ok\":false,\"msg\":\"Sin sesion\"}");
            return;
        }

        int uid = (int) s.getAttribute("usuarioId");

        // Leer puntos
        int puntos = 0;
        try {
            String p = q.getParameter("puntos");
            if(p != null && !p.trim().isEmpty())
                puntos = Integer.parseInt(p.trim());
        } catch(Exception e){ puntos = 0; }

        // Leer categoriaId
        int catId = 1;
        try {
            String c = q.getParameter("categoriaId");
            if(c != null && !c.trim().isEmpty())
                catId = Integer.parseInt(c.trim());
        } catch(Exception e){ catId = 1; }

        // Guardar en BD
        try(Connection c = Conexion.get();
            PreparedStatement ps = c.prepareStatement(
                "INSERT INTO puntajes(usuario_id,categoria_id,puntos) VALUES(?,?,?)")) {
            ps.setInt(1, uid);
            ps.setInt(2, catId);
            ps.setInt(3, puntos);
            ps.executeUpdate();
        } catch(SQLException e){
            out.print("{\"ok\":false,\"msg\":\"Error BD\"}");
            return;
        }

        // Total acumulado
        int totalPts = 0;
        try(Connection c = Conexion.get();
            PreparedStatement ps = c.prepareStatement(
                "SELECT COALESCE(SUM(puntos),0) FROM puntajes WHERE usuario_id=?")) {
            ps.setInt(1, uid);
            ResultSet rs = ps.executeQuery();
            if(rs.next()) totalPts = rs.getInt(1);
        } catch(SQLException e){ e.printStackTrace(); }

        int pct = Math.min(100, (totalPts * 100) / 1200);

        // Bitácora
        String sub = q.getParameter("sub");
        if(sub == null) sub = "cat"+catId;
        try { new BitacoraDAO().registrar(uid,"quiz","Sub:"+sub+" Pts:"+puntos,q.getRemoteAddr()); }
        catch(Exception e){}

        out.print("{\"ok\":true,\"puntos\":"+puntos+",\"totalPuntos\":"+totalPts+",\"porcentaje\":"+pct+"}");
    }
}