package Servlets;

import Modelo.*;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/login")
public class ServletLogin extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String email    = req.getParameter("email");
        String password = req.getParameter("password");
        String ruta     = getServletContext().getRealPath("/data/usuarios.txt");
        GestionarTecnicos gestor = new GestionarTecnicos(ruta);
        Tecnico tecnico = gestor.login(email, password);
        if (tecnico != null) {
            HttpSession session = req.getSession();
            session.setAttribute("tecnicoLogueado", tecnico);
            res.sendRedirect("index.jsp");
        } else {
            res.sendRedirect("login.jsp?error=true");
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        res.sendRedirect("login.jsp");
    }
}
