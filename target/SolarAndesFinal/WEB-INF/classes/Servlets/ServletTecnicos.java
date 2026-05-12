package Servlets;

import Modelo.*;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/tecnicos")
public class ServletTecnicos extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        res.sendRedirect("adminUsers.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String accion = req.getParameter("accion");
        String ruta   = getServletContext().getRealPath("/data/usuarios.txt");
        GestionarTecnicos gestor = new GestionarTecnicos(ruta);

        if ("crear".equals(accion)) {
            String id = req.getParameter("id");
            if (gestor.buscar(id) != null) {
                res.sendRedirect("registroUsers.jsp?error=duplicado"); return;
            }
            Tecnico t = new Tecnico(id,
                req.getParameter("nombre"), req.getParameter("apellido"),
                req.getParameter("especialidad"), req.getParameter("telefono"),
                req.getParameter("email"), req.getParameter("password"));
            gestor.agregar(t);
            res.sendRedirect("registroUsers.jsp?success=true");

        } else if ("editar".equals(accion)) {
            String id = req.getParameter("id");
            Tecnico existente = gestor.buscar(id);
            String pwd = req.getParameter("password");
            if (pwd == null || pwd.trim().isEmpty())
                pwd = (existente != null) ? existente.getPassword() : "";
            Tecnico t = new Tecnico(id,
                req.getParameter("nombre"), req.getParameter("apellido"),
                req.getParameter("especialidad"), req.getParameter("telefono"),
                req.getParameter("email"), pwd);
            gestor.actualizar(t);
            res.sendRedirect("adminUsers.jsp?success=editado");

        } else if ("eliminar".equals(accion)) {
            gestor.eliminar(req.getParameter("id"));
            res.sendRedirect("adminUsers.jsp?success=eliminado");

        } else {
            res.sendRedirect("adminUsers.jsp");
        }
    }
}
