package com.hotel.dao;

import com.hotel.modelo.Habitacion;
import com.hotel.modelo.Reserva;
import com.hotel.modelo.Usuario;
import com.hotel.util.ConexionBD;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import org.mindrot.jbcrypt.BCrypt;

public class UsuarioDAO {

    public void registrar(Usuario u) throws SQLException {
        String sql = "INSERT INTO usuario (nombre, email, password_hash, telefono, documento, id_rol) VALUES (?, ?, ?, ?, ?, 2)";
        try (Connection cn = ConexionBD.getConnection(); PreparedStatement ps = cn.prepareStatement(sql)) {

            String hash = BCrypt.hashpw(u.getPassword(), BCrypt.gensalt());
            ps.setString(1, u.getNombre());
            ps.setString(2, u.getEmail());
            ps.setString(3, hash);
            ps.setString(4, u.getTelefono());
            ps.setString(5, u.getDocumento());
            ps.executeUpdate();
        }
    }

    public Usuario login(String email, String password) throws SQLException {
        String sql = "SELECT * FROM usuario WHERE email = ?";
        try (Connection cn = ConexionBD.getConnection(); PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String stored = rs.getString("password_hash");

                    boolean ok = false;
                    if (stored == null) {
                        ok = false;
                    } else {
                        // Si parece un hash BCrypt (empieza por $2a$ $2b$ $2y$) -> usar BCrypt
                        if (stored.startsWith("$2a$") || stored.startsWith("$2b$") || stored.startsWith("$2y$")) {
                            ok = org.mindrot.jbcrypt.BCrypt.checkpw(password, stored);
                        } else {
                            ok = stored.equals(password);
                        }
                    }

                    if (ok) {
                        Usuario u = new Usuario();
                        u.setId(rs.getInt("id"));
                        u.setNombre(rs.getString("nombre"));
                        u.setEmail(rs.getString("email"));
                        u.setTelefono(rs.getString("telefono"));
                        u.setDocumento(rs.getString("documento"));
                        u.setIdRol(rs.getInt("id_rol"));
                        return u;
                    }
                }
            }
        }
        return null;
    }

    public List<Usuario> listar() throws SQLException {
        List<Usuario> lista = new ArrayList<>();
        String sql = "SELECT u.*, r.nombre AS rolNombre FROM usuario u JOIN rol r ON u.id_rol = r.id";
        try (Connection cn = ConexionBD.getConnection(); PreparedStatement ps = cn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Usuario u = new Usuario();
                u.setId(rs.getInt("id"));
                u.setNombre(rs.getString("nombre"));
                u.setEmail(rs.getString("email"));
                u.setTelefono(rs.getString("telefono"));
                u.setDocumento(rs.getString("documento"));
                u.setIdRol(rs.getInt("id_rol"));
                u.setRolNombre(rs.getString("rolNombre"));
                lista.add(u);
            }
        }
        return lista;
    }

    public void actualizar(Usuario u) throws SQLException {
        String sql = "UPDATE usuario SET nombre=?, email=?, telefono=?, documento=?, id_rol=? WHERE id=?";
        try (Connection cn = ConexionBD.getConnection(); PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, u.getNombre());
            ps.setString(2, u.getEmail());
            ps.setString(3, u.getTelefono());
            ps.setString(4, u.getDocumento());
            ps.setInt(5, u.getIdRol());
            ps.setInt(6, u.getId());
            ps.executeUpdate();
        }
    }

    public void cambiarRol(int idUsuario, int nuevoRol) throws SQLException {
        String sql = "UPDATE usuario SET id_rol=? WHERE id=?";
        try (Connection cn = ConexionBD.getConnection(); PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, nuevoRol);
            ps.setInt(2, idUsuario);
            ps.executeUpdate();
        }
    }

    public void eliminar(int id) throws SQLException {
        try (Connection cn = ConexionBD.getConnection()) {

            String checkSql = "SELECT email FROM usuario WHERE id = ?";
            try (PreparedStatement check = cn.prepareStatement(checkSql)) {
                check.setInt(1, id);
                ResultSet rs = check.executeQuery();
                if (rs.next()) {
                    String email = rs.getString("email");
                    if ("admin@hotel.com".equalsIgnoreCase(email)) {
                        throw new SQLException("❌ No se puede eliminar el administrador principal del sistema.");
                    }
                }
            }

            String sqlReservas = "DELETE FROM reserva WHERE id_usuario = ?";
            try (PreparedStatement ps1 = cn.prepareStatement(sqlReservas)) {
                ps1.setInt(1, id);
                ps1.executeUpdate();
            }

            String sqlUsuario = "DELETE FROM usuario WHERE id = ?";
            try (PreparedStatement ps2 = cn.prepareStatement(sqlUsuario)) {
                ps2.setInt(1, id);
                ps2.executeUpdate();
            }
        }
    }

    public Usuario obtenerPorId(int id) throws SQLException {
        String sql = "SELECT u.*, r.nombre AS rolNombre FROM usuario u JOIN rol r ON u.id_rol = r.id WHERE u.id = ?";
        try (Connection cn = ConexionBD.getConnection(); PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Usuario u = new Usuario();
                u.setId(rs.getInt("id"));
                u.setNombre(rs.getString("nombre"));
                u.setEmail(rs.getString("email"));
                u.setTelefono(rs.getString("telefono"));
                u.setDocumento(rs.getString("documento"));
                u.setIdRol(rs.getInt("id_rol"));
                u.setRolNombre(rs.getString("rolNombre"));
                return u;
            }
        }
        return null;
    }

}
