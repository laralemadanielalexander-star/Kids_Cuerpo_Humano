package dao;
import modelo.Usuario; import util.*; import java.sql.*; import java.util.*;
public class UsuarioDAO {
    public Usuario login(String correo, String clave) {
        String sql="SELECT * FROM usuarios WHERE correo=? AND clave=? AND estado='activo'";
        try(Connection c=Conexion.get();PreparedStatement ps=c.prepareStatement(sql)){
            ps.setString(1,correo); ps.setString(2,Encriptador.sha256(clave));
            ResultSet rs=ps.executeQuery(); if(rs.next()) return map(rs);
        }catch(SQLException e){e.printStackTrace();} return null;
    }
    public boolean registrar(Usuario u){
        String sql="INSERT INTO usuarios(nombre,correo,clave,perfil,estado)VALUES(?,?,?,?,?)";
        try(Connection c=Conexion.get();PreparedStatement ps=c.prepareStatement(sql)){
            ps.setString(1,u.getNombre()); ps.setString(2,u.getCorreo());
            ps.setString(3,Encriptador.sha256(u.getClave())); ps.setString(4,"estudiante"); ps.setString(5,"activo");
            return ps.executeUpdate()>0;
        }catch(SQLException e){e.printStackTrace();} return false;
    }
    public boolean existeCorreo(String correo){
        try(Connection c=Conexion.get();PreparedStatement ps=c.prepareStatement("SELECT COUNT(*) FROM usuarios WHERE correo=?")){
            ps.setString(1,correo); ResultSet rs=ps.executeQuery(); if(rs.next()) return rs.getInt(1)>0;
        }catch(SQLException e){e.printStackTrace();} return false;
    }
    public List<Usuario> listar(){
        List<Usuario> l=new ArrayList<>();
        try(Connection c=Conexion.get();PreparedStatement ps=c.prepareStatement("SELECT * FROM usuarios ORDER BY id");ResultSet rs=ps.executeQuery()){
            while(rs.next()) l.add(map(rs));
        }catch(SQLException e){e.printStackTrace();} return l;
    }
    public boolean cambiarEstado(int id,String estado){
        try(Connection c=Conexion.get();PreparedStatement ps=c.prepareStatement("UPDATE usuarios SET estado=? WHERE id=?")){
            ps.setString(1,estado); ps.setInt(2,id); return ps.executeUpdate()>0;
        }catch(SQLException e){e.printStackTrace();} return false;
    }
    public boolean actualizar(Usuario u){
        try(Connection c=Conexion.get();PreparedStatement ps=c.prepareStatement("UPDATE usuarios SET nombre=?,correo=?,perfil=? WHERE id=?")){
            ps.setString(1,u.getNombre()); ps.setString(2,u.getCorreo()); ps.setString(3,u.getPerfil()); ps.setInt(4,u.getId());
            return ps.executeUpdate()>0;
        }catch(SQLException e){e.printStackTrace();} return false;
    }
    public boolean eliminar(int id){
        try(Connection c=Conexion.get();PreparedStatement ps=c.prepareStatement("DELETE FROM usuarios WHERE id=?")){
            ps.setInt(1,id); return ps.executeUpdate()>0;
        }catch(SQLException e){e.printStackTrace();} return false;
    }
    private Usuario map(ResultSet rs) throws SQLException {
        Usuario u=new Usuario();
        u.setId(rs.getInt("id")); u.setNombre(rs.getString("nombre")); u.setCorreo(rs.getString("correo"));
        u.setPerfil(rs.getString("perfil")); u.setEstado(rs.getString("estado"));
        Timestamp ts=rs.getTimestamp("fecha_registro");
        if(ts!=null) u.setFechaRegistro(ts.toString().substring(0,16));
        return u;
    }
}
