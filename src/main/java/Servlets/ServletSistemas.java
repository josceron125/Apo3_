package Servlets;

import Modelo.*;
import java.io.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;

@WebServlet("/sistemas")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024)
public class ServletSistemas extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        res.sendRedirect("adminItems.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String accion = req.getParameter("accion");
        String ruta   = getServletContext().getRealPath("/data/sistemas.txt");
        GestionarSistemas gestor = new GestionarSistemas(ruta);
        String id = req.getParameter("id");

        if ("crear".equals(accion) || "editar".equals(accion)) {
            if ("crear".equals(accion) && gestor.buscar(id) != null) {
                res.sendRedirect("registroItems.jsp?error=duplicado"); return;
            }
            double kw = Double.parseDouble(req.getParameter("capacidadKW"));

            Part partImg = req.getPart("imagen");
            String nombreImg = (partImg != null) ? partImg.getSubmittedFileName() : "";
            String rutaImgRel;
            if (nombreImg != null && !nombreImg.isEmpty()) {
                rutaImgRel = "images/" + nombreImg;
                String abs = getServletContext().getRealPath(rutaImgRel);
                new File(abs).getParentFile().mkdirs();
                partImg.write(abs);
            } else {
                SistemaSolar ex = gestor.buscar(id);
                rutaImgRel = (ex != null) ? ex.getImagen() : "images/default.png";
            }

            SistemaSolar s = new SistemaSolar(id,
                req.getParameter("zona"), req.getParameter("comunidad"),
                kw, req.getParameter("estado"),
                req.getParameter("fechaInstalacion"), rutaImgRel);

            if ("crear".equals(accion)) {
                gestor.agregar(s);
                res.sendRedirect("registroItems.jsp?success=true");
            } else {
                gestor.actualizar(s);
                res.sendRedirect("adminItems.jsp?success=editado");
            }

        } else if ("eliminar".equals(accion)) {
            gestor.eliminar(id);
            res.sendRedirect("adminItems.jsp?success=eliminado");
        } else {
            res.sendRedirect("adminItems.jsp");
        }
    }
}
