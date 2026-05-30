package com.hotel.dao;

import com.hotel.modelo.Reserva;
import com.hotel.util.ConexionBD;
import java.sql.*;
import java.util.*;

public class ReservaDAO {

    public int crear(Reserva r) throws SQLException {
        String sql = "INSERT INTO reserva (id_usuario,id_habitacion,fecha_entrada,fecha_salida,total) VALUES (?,?,?,?,?)";
        try (Connection cn = ConexionBD.getConnection(); PreparedStatement ps = cn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, r.getIdUsuario());
            ps.setInt(2, r.getIdHabitacion());
            ps.setDate(3, r.getFechaEntrada());
            ps.setDate(4, r.getFechaSalida());
            ps.setDouble(5, r.getTotal());
            int rows = ps.executeUpdate();
            if (rows > 0) {
                try (ResultSet k = ps.getGeneratedKeys()) {
                    if (k.next()) {
                        return k.getInt(1);
                    }
                }
            }
        }
        return 0;
    }

    public List<Reserva> listar() throws SQLException {
        List<Reserva> lista = new ArrayList<>();
        String sql = "SELECT r.*, u.nombre AS usuarioNombre, h.numero AS habitacionNumero "
                + "FROM reserva r "
                + "JOIN usuario u ON u.id = r.id_usuario "
                + "JOIN habitacion h ON h.id = r.id_habitacion "
                + "ORDER BY r.id DESC";
        try (Connection cn = ConexionBD.getConnection(); PreparedStatement ps = cn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Reserva r = new Reserva();
                r.setId(rs.getInt("id"));
                r.setIdUsuario(rs.getInt("id_usuario"));
                r.setIdHabitacion(rs.getInt("id_habitacion"));
                r.setFechaEntrada(rs.getDate("fecha_entrada"));
                r.setFechaSalida(rs.getDate("fecha_salida"));
                r.setTotal(rs.getDouble("total"));
                r.setUsuarioNombre(rs.getString("usuarioNombre"));
                r.setHabitacionNumero(rs.getString("habitacionNumero"));
                lista.add(r);
            }
        }
        return lista;
    }

    public java.util.List<Reserva> listarPorUsuario(int idUsuario) throws SQLException {
        String sql = "SELECT r.*, u.nombre AS usuarioNombre, h.numero AS habitacionNumero "
                + "FROM reserva r "
                + "JOIN usuario u ON u.id = r.id_usuario "
                + "JOIN habitacion h ON h.id = r.id_habitacion "
                + "WHERE r.id_usuario=? ORDER BY r.id DESC";
        java.util.List<Reserva> out = new java.util.ArrayList<>();
        try (Connection cn = ConexionBD.getConnection(); PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, idUsuario);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    out.add(map(rs));
                }
            }
        }
        return out;
    }

    private Reserva map(ResultSet rs) throws SQLException {
        Reserva r = new Reserva();
        r.setId(rs.getInt("id"));
        r.setIdUsuario(rs.getInt("id_usuario"));
        r.setIdHabitacion(rs.getInt("id_habitacion"));
        r.setFechaEntrada(rs.getDate("fecha_entrada"));
        r.setFechaSalida(rs.getDate("fecha_salida"));
        r.setTotal(rs.getDouble("total"));
        r.setFechaReserva(rs.getTimestamp("fecha_reserva"));
        try {
            r.setUsuarioNombre(rs.getString("usuarioNombre"));
        } catch (Exception ignore) {
        }
        try {
            r.setHabitacionNumero(rs.getString("habitacionNumero"));
        } catch (Exception ignore) {
        }
        return r;
    }
}
