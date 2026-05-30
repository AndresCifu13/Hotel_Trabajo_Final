package com.hotel.servicio;

import com.hotel.dao.HabitacionDAO;
import com.hotel.modelo.Habitacion;
import java.sql.SQLException;
import java.util.List;

public class GestionarHotel {

    private final HabitacionDAO habitacionDAO = new HabitacionDAO();

    public List<Habitacion> listarHabitaciones() throws SQLException {
        return habitacionDAO.listar();
    }
}
