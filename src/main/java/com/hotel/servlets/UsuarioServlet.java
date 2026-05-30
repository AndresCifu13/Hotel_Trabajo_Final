package com.hotel.servlets;

import com.hotel.dao.UsuarioDAO;
import com.hotel.modelo.Usuario;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/usuario")
public class UsuarioServlet extends HttpServlet {

    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        if (accion == null) {
            accion = "listar";
        }

        try {
            switch (accion) {
                case "editar":
                    mostrarFormularioEditar(request, response);
                    break;

                case "actualizar":
                    actualizarUsuario(request, response);
                    break;

                default:
                    response.sendRedirect(request.getContextPath() + "/admin?accion=panel");
                    break;
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("/views/error.jsp").forward(request, response);
        }
    }

   
    private void mostrarFormularioEditar(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        Usuario u = usuarioDAO.obtenerPorId(id);

        if (u == null) {
            response.sendRedirect(request.getContextPath() + "/admin?accion=panel&msg=⚠️ Usuario no encontrado");
            return;
        }

        request.setAttribute("usuarioEditar", u);

        request.getRequestDispatcher("usuario_editar.jsp").forward(request, response);
    }

    private void actualizarUsuario(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String nombre = request.getParameter("nombre");
            String email = request.getParameter("email");
            String telefono = request.getParameter("telefono");
            String documento = request.getParameter("documento");
            int idRol = Integer.parseInt(request.getParameter("idRol"));

            Usuario u = new Usuario();
            u.setId(id);
            u.setNombre(nombre);
            u.setEmail(email);
            u.setTelefono(telefono);
            u.setDocumento(documento);
            u.setIdRol(idRol);

            usuarioDAO.actualizar(u);
            System.out.println("✅ Usuario actualizado correctamente con ID: " + id);

            String redirectURL = request.getContextPath() + "/admin?accion=panel&msg=✅ Usuario actualizado correctamente";
            request.getRequestDispatcher("admin_panel.jsp").forward(request, response);


        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("text/html;charset=UTF-8");
            response.getWriter().println("<h3 style='color:red;'>❌ Error al actualizar usuario:</h3>");
            response.getWriter().println("<pre>" + e.getMessage() + "</pre>");
        }
    }
}
