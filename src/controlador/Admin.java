package controlador;
import dao.*; import modelo.Usuario;
import jakarta.servlet.*; import jakarta.servlet.http.*; import java.io.IOException;

public class Admin extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest q, HttpServletResponse r)
            throws ServletException, IOException {
        q.setCharacterEncoding("UTF-8");
        if(!esAdmin(q,r)) return;

        String accion = q.getParameter("accion");
        UsuarioDAO dao = new UsuarioDAO();
        int adminId = (int) q.getSession().getAttribute("usuarioId");
        BitacoraDAO bit = new BitacoraDAO();

        switch(accion != null ? accion : "") {
            case "bloquear" -> {
                int id = Integer.parseInt(q.getParameter("id"));
                dao.cambiarEstado(id, "bloqueado");
                bit.registrar(adminId, "bloquear_usuario", "ID:"+id, q.getRemoteAddr());
                q.getSession().setAttribute("msg", "✅ Usuario bloqueado.");
            }
            case "activar" -> {
                int id = Integer.parseInt(q.getParameter("id"));
                dao.cambiarEstado(id, "activo");
                bit.registrar(adminId, "activar_usuario", "ID:"+id, q.getRemoteAddr());
                q.getSession().setAttribute("msg", "✅ Usuario activado.");
            }
            case "eliminar" -> {
                int id = Integer.parseInt(q.getParameter("id"));
                // Primero borrar puntajes del usuario (FK constraint)
                try(java.sql.Connection c = util.Conexion.get();
                    java.sql.PreparedStatement ps = c.prepareStatement(
                        "DELETE FROM puntajes WHERE usuario_id=?")) {
                    ps.setInt(1, id); ps.executeUpdate();
                } catch(Exception e){ e.printStackTrace(); }
                // Luego borrar bitácora del usuario
                try(java.sql.Connection c = util.Conexion.get();
                    java.sql.PreparedStatement ps = c.prepareStatement(
                        "DELETE FROM bitacora WHERE usuario_id=?")) {
                    ps.setInt(1, id); ps.executeUpdate();
                } catch(Exception e){ e.printStackTrace(); }
                // Finalmente borrar el usuario
                dao.eliminar(id);
                bit.registrar(adminId, "eliminar_usuario", "ID:"+id, q.getRemoteAddr());
                q.getSession().setAttribute("msg", "✅ Usuario eliminado.");
            }
            case "actualizar" -> {
                Usuario u = new Usuario();
                u.setId(Integer.parseInt(q.getParameter("id")));
                u.setNombre(q.getParameter("nombre"));
                u.setCorreo(q.getParameter("correo"));
                u.setPerfil(q.getParameter("perfil"));
                dao.actualizar(u);
                bit.registrar(adminId, "actualizar_usuario", "ID:"+u.getId(), q.getRemoteAddr());
                q.getSession().setAttribute("msg", "✅ Usuario actualizado.");
            }
        }

        // ← CORREGIDO: usa contextPath
        r.sendRedirect(q.getContextPath() + "/admin");
    }

    @Override
    protected void doGet(HttpServletRequest q, HttpServletResponse r)
            throws ServletException, IOException {
        if(!esAdmin(q,r)) return;
        q.setAttribute("listaUsuarios", new UsuarioDAO().listar());
        q.setAttribute("bitacora",      new BitacoraDAO().listar());
        q.getRequestDispatcher("/vistas/admin/usuarios.jsp").forward(q, r);
    }

    private boolean esAdmin(HttpServletRequest q, HttpServletResponse r)
            throws IOException {
        HttpSession s = q.getSession(false);
        if(s == null || !"admin".equals(s.getAttribute("usuarioPerfil"))){
            r.sendRedirect(q.getContextPath() + "/vistas/login.jsp");
            return false;
        }
        return true;
    }
}