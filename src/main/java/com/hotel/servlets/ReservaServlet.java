package com.hotel.servlets;

import com.hotel.dao.ReservaDAO;
import com.hotel.modelo.Reserva;
import com.hotel.modelo.Usuario;
import com.hotel.util.CorreoUtil;

import javax.mail.MessagingException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.sql.SQLException;

@WebServlet(name = "ReservaServlet", urlPatterns = {"/reserva"})
public class ReservaServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String accion = req.getParameter("accion");
        if (!"crear".equals(accion)) {
            resp.sendRedirect("habitaciones.jsp");
            return;
        }

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("usuario") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }
        Usuario u = (Usuario) session.getAttribute("usuario");

        try {
            int idHabitacion = Integer.parseInt(req.getParameter("idHabitacion"));
            Date fE = Date.valueOf(req.getParameter("fechaEntrada"));
            Date fS = Date.valueOf(req.getParameter("fechaSalida"));
            double total = Double.parseDouble(req.getParameter("total"));

            Reserva r = new Reserva();
            r.setIdUsuario(u.getId());
            r.setIdHabitacion(idHabitacion);
            r.setFechaEntrada(fE);
            r.setFechaSalida(fS);
            r.setTotal(total);
            new ReservaDAO().crear(r);

            String detalle = "Habitación ID: " + idHabitacion + "\n"
                    + "Entrada: " + fE + "\n"
                    + "Salida: " + fS + "\n"
                    + "Total: " + total;

            try {
                CorreoUtil.enviarNotificacionReservaCliente(u.getEmail(), u.getNombre(), detalle);
                CorreoUtil.enviarNotificacionReservaAdmin(u.getNombre(), detalle);
            } catch (MessagingException ignore) {
            }

            resp.sendRedirect("perfil.jsp?msg=Reserva+creada+correctamente");
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("habitaciones.jsp?error=No+fue+posible+crear+la+reserva");
        }
    }
}
