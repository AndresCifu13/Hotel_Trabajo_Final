package com.hotel.modelo;

public class Habitacion {

    private int id;
    private String numero;
    private String tipo;
    private int capacidad;
    private double precio;
    private String descripcion;
    private String estado;

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNumero() {
        return numero;
    }

    public void setNumero(String n) {
        this.numero = n;
    }

    public String getTipo() {
        return tipo;
    }

    public void setTipo(String t) {
        this.tipo = t;
    }

    public int getCapacidad() {
        return capacidad;
    }

    public void setCapacidad(int c) {
        this.capacidad = c;
    }

    public double getPrecio() {
        return precio;
    }

    public void setPrecio(double p) {
        this.precio = p;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String d) {
        this.descripcion = d;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String e) {
        this.estado = e;
    }
}
