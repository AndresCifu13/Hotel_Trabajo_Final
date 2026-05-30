package com.hotel.modelo;

import java.sql.Date;

public class Reserva {

    private int id;
    private int idUsuario;
    private int idHabitacion;
    private Date fechaEntrada;
    private Date fechaSalida;
    private double total;
    private java.sql.Timestamp fechaReserva;
    private String usuarioNombre;
    private String habitacionNumero;

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(int v) {
        this.idUsuario = v;
    }

    public int getIdHabitacion() {
        return idHabitacion;
    }

    public void setIdHabitacion(int v) {
        this.idHabitacion = v;
    }

    public Date getFechaEntrada() {
        return fechaEntrada;
    }

    public void setFechaEntrada(Date v) {
        this.fechaEntrada = v;
    }

    public Date getFechaSalida() {
        return fechaSalida;
    }

    public void setFechaSalida(Date v) {
        this.fechaSalida = v;
    }

    public double getTotal() {
        return total;
    }

    public void setTotal(double v) {
        this.total = v;
    }

    public java.sql.Timestamp getFechaReserva() {
        return fechaReserva;
    }

    public void setFechaReserva(java.sql.Timestamp v) {
        this.fechaReserva = v;
    }

    public String getUsuarioNombre() {
        return usuarioNombre;
    }

    public void setUsuarioNombre(String v) {
        this.usuarioNombre = v;
    }

    public String getHabitacionNumero() {
        return habitacionNumero;
    }

    public void setHabitacionNumero(String v) {
        this.habitacionNumero = v;
    }
}
