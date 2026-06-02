package controlador;
import dao.*; import modelo.Usuario;
import jakarta.servlet.*; 
import jakarta.servlet.http.*; import java.io.IOException;


public class Login extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest q, HttpServletResponse r) throws ServletException, IOException {
        q.setCharacterEncoding("UTF-8");
        String correo = q.getParameter("correo");
        String clave  = q.getParameter("clave");

        if (correo == null || clave == null || correo.isBlank() || clave.isBlank()) {
            q.setAttribute("error", "Completa todos los campos.");
            q.getRequestDispatcher("/vistas/login.jsp").forward(q, r);
            return;
        }

        Usuario u = new UsuarioDAO().login(correo.trim(), clave);

        if (u != null) {
            HttpSession s = q.getSession();
            s.setAttribute("usuario",        u);
            s.setAttribute("usuarioId",      u.getId());
            s.setAttribute("usuarioNombre",  u.getNombre());
            s.setAttribute("usuarioPerfil",  u.getPerfil());

            new BitacoraDAO().registrar(u.getId(), "login", "Ingresó al sistema", q.getRemoteAddr());

            // ── CORRECCIÓN: agregar contextPath ──
            String base = q.getContextPath();
            if (u.esAdmin()) {
                r.sendRedirect(base + "/vistas/admin/dashboard.jsp");
            } else {
                r.sendRedirect(base + "/vistas/estudiante/categorias.jsp");
            }

        } else {
            q.setAttribute("error", "Correo o contraseña incorrectos, o usuario bloqueado.");
            q.getRequestDispatcher("/vistas/login.jsp").forward(q, r);
        }
    }

    @Override
    protected void doGet(HttpServletRequest q, HttpServletResponse r) throws ServletException, IOException {
        q.getRequestDispatcher("/vistas/login.jsp").forward(q, r);
    }
}