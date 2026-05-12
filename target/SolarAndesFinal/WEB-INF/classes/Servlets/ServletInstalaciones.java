package Servlets;

import Modelo.*;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/instalaciones")
public class ServletInstalaciones extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        res.sendRedirect("instalacion.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String accion = req.getParameter("accion");
        String rutaRep = getServletContext().getRealPath("/data/reporte.txt");
        GestionarInstalaciones gestor = new GestionarInstalaciones(rutaRep);

        if ("crear".equals(accion)) {
            String id = req.getParameter("idInstalacion");
            if (gestor.buscar(id) != null) {
                res.sendRedirect("instalacion.jsp?error=duplicado"); return;
            }
            double costo = Double.parseDouble(req.getParameter("costo"));
            Instalacion inst = new Instalacion(id,
                req.getParameter("idTecnico"), req.getParameter("idSistema"),
                req.getParameter("fecha"), req.getParameter("observaciones"), costo);
            gestor.agregar(inst);
            res.sendRedirect("instalacion.jsp?success=true");

        } else if ("eliminar".equals(accion)) {
            gestor.eliminar(req.getParameter("idInstalacion"));
            res.sendRedirect("instalacion.jsp?success=eliminado");

        } else {
            res.sendRedirect("instalacion.jsp");
        }
    }
}
