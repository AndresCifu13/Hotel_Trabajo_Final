package com.hotel.servlets;

import com.hotel.dao.UsuarioDAO;
import com.hotel.dao.HabitacionDAO;
import com.hotel.dao.ReservaDAO;
import com.hotel.modelo.Usuario;
import com.hotel.modelo.Habitacion;
import com.hotel.modelo.Reserva;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {

    private final UsuarioDAO usuarioDAO = new UsuarioDAO();
    private final HabitacionDAO habitacionDAO = new HabitacionDAO();
    private final ReservaDAO reservaDAO = new ReservaDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        if (accion == null) accion = "panel";

        try {
            switch (accion) {
                case "panel":
                    mostrarPanel(request, response);
                    break;

                case "eliminar":
                    eliminarUsuario(request, response);
                    break;

                default:
                    mostrarPanel(request, response);
                    break;
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("admin.jsp").forward(request, response);
        }
    }

    private void mostrarPanel(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("usuario") == null) {
            response.sendRedirect("login.jsp?msg=Debes iniciar sesión primero");
            return;
        }

        List<Usuario> usuarios = usuarioDAO.listar();
        List<Habitacion> habitaciones = habitacionDAO.listar();
        List<Reserva> reservas = reservaDAO.listar();

        request.setAttribute("usuarios", usuarios);
        request.setAttribute("habitaciones", habitaciones);
        request.setAttribute("reservas", reservas);

        request.getRequestDispatcher("admin.jsp").forward(request, response);
    }

    private void eliminarUsuario(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        Usuario u = usuarioDAO.obtenerPorId(id);

        if (u == null) {
            response.sendRedirect("admin?accion=panel&msg=⚠️ Usuario no encontrado");
            return;
        }

        if ("admin@hotel.com".equalsIgnoreCase(u.getEmail())) {
            response.sendRedirect("admin?accion=panel&msg=❌ No se puede eliminar el administrador principal");
            return;
        }

        usuarioDAO.eliminar(id);
        response.sendRedirect("admin?accion=panel&msg=🗑️ Usuario eliminado correctamente");
    }
}
