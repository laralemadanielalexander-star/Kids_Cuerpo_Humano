package controlador;
import dao.UsuarioDAO;
import modelo.Usuario;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

public class Registro extends HttpServlet {

    private static final String REG = "^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$";

    @Override
    protected void doPost(HttpServletRequest q, HttpServletResponse r)
            throws ServletException, IOException {
        q.setCharacterEncoding("UTF-8");

        String nombre = q.getParameter("nombre");
        String correo = q.getParameter("correo");
        String clave  = q.getParameter("clave");
        String clave2 = q.getParameter("clave2");
        String origen = q.getParameter("origen"); // "admin" si viene del panel

        // Validaciones
        if (nombre == null || nombre.isBlank()) {
            err(q, r, "El nombre es obligatorio.", correo, origen); return;
        }
        if (correo == null || !correo.trim().matches(REG)) {
            err(q, r, "Correo electrónico no válido.", correo, origen); return;
        }
        if (clave == null || clave.length() < 8) {
            err(q, r, "La contraseña debe tener mínimo 8 caracteres.", correo, origen); return;
        }
        if (!clave.equals(clave2)) {
            err(q, r, "Las contraseñas no coinciden.", correo, origen); return;
        }

        UsuarioDAO dao = new UsuarioDAO();
        if (dao.existeCorreo(correo.trim())) {
            err(q, r, "Ese correo ya está registrado.", correo, origen); return;
        }

        // Guardar usuario
        Usuario u = new Usuario();
        u.setNombre(nombre.trim());
        u.setCorreo(correo.trim().toLowerCase());
        u.setClave(clave);

        if (dao.registrar(u)) {
            if ("admin".equals(origen)) {
                // Viene del admin → volver a gestión usuarios con mensaje
                q.getSession().setAttribute("msg", "✅ Usuario '" + nombre.trim() + "' creado correctamente.");
                r.sendRedirect(q.getContextPath() + "/admin");
            } else {
                // Viene del registro público → ir al login
                q.setAttribute("exito", "¡Cuenta creada! Ya puedes iniciar sesión.");
                q.getRequestDispatcher("/vistas/login.jsp").forward(q, r);
            }
        } else {
            err(q, r, "Error al registrar. Intenta de nuevo.", correo, origen);
        }
    }

    private void err(HttpServletRequest q, HttpServletResponse r,
                     String msg, String correo, String origen)
            throws ServletException, IOException {
        if ("admin".equals(origen)) {
            q.getSession().setAttribute("msg", "❌ " + msg);
            r.sendRedirect(q.getContextPath() + "/admin");
        } else {
            q.setAttribute("error", msg);
            q.setAttribute("correoAnterior", correo);
            q.getRequestDispatcher("/vistas/registro.jsp").forward(q, r);
        }
    }

    @Override
    protected void doGet(HttpServletRequest q, HttpServletResponse r)
            throws ServletException, IOException {
        q.getRequestDispatcher("/vistas/registro.jsp").forward(q, r);
    }
}