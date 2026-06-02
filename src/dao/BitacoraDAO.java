package dao;
import util.Conexion; import java.sql.*; import java.util.*;
public class BitacoraDAO {
    public void registrar(int uid, String accion, String detalle, String ip){
        try(Connection c=Conexion.get();PreparedStatement ps=c.prepareStatement("INSERT INTO bitacora(usuario_id,accion,detalle,ip)VALUES(?,?,?,?)")){
            ps.setInt(1,uid); ps.setString(2,accion); ps.setString(3,detalle); ps.setString(4,ip);
            ps.executeUpdate();
        }catch(SQLException e){e.printStackTrace();}
    }
    public List<Map<String,String>> listar(){
        List<Map<String,String>> l=new ArrayList<>();
        String sql="SELECT b.id,u.correo,b.accion,b.detalle,b.ip,TO_CHAR(b.fecha,'DD/MM/YYYY HH24:MI') AS fecha FROM bitacora b LEFT JOIN usuarios u ON b.usuario_id=u.id ORDER BY b.fecha DESC LIMIT 100";
        try(Connection c=Conexion.get();PreparedStatement ps=c.prepareStatement(sql);ResultSet rs=ps.executeQuery()){
            while(rs.next()){
                Map<String,String> m=new LinkedHashMap<>();
                m.put("id",    rs.getString("id"));
                m.put("correo",rs.getString("correo")!=null?rs.getString("correo"):"sistema");
                m.put("accion",rs.getString("accion"));
                m.put("detalle",rs.getString("detalle")!=null?rs.getString("detalle"):"");
                m.put("ip",    rs.getString("ip")!=null?rs.getString("ip"):"");
                m.put("fecha", rs.getString("fecha"));
                l.add(m);
            }
        }catch(SQLException e){e.printStackTrace();} return l;
    }
}
