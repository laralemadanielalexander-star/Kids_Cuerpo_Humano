package controlador;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*; import java.io.IOException;


public class Logout extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest q, HttpServletResponse r) throws IOException {
        HttpSession s=q.getSession(false); if(s!=null) s.invalidate();
        r.sendRedirect(q.getContextPath()+"/vistas/login.jsp");
    }
}
