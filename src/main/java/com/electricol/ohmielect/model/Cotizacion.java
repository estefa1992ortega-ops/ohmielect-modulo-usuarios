package com.electricol.ohmielect.model;

/**
 * Modelo que representa una cotizacion de resistencia industrial en OhmiElec.
 * Trazable a casos de uso e historias de usuario del sistema Electricol.
 */
public class Cotizacion {

    private int id;
    private String cliente;
    private String tipoResistencia;
    private int cantidad;
    private double precioUnitario;

    public Cotizacion() {
    }

    public Cotizacion(int id, String cliente, String tipoResistencia, int cantidad, double precioUnitario) {
        this.id = id;
        this.cliente = cliente;
        this.tipoResistencia = tipoResistencia;
        this.cantidad = cantidad;
        this.precioUnitario = precioUnitario;
    }

    /**
     * Calcula el subtotal de la cotizacion multiplicando cantidad por precio unitario.
     */
    public double calcularSubtotal() {
        return this.cantidad * this.precioUnitario;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getCliente() {
        return cliente;
    }

    public void setCliente(String cliente) {
        this.cliente = cliente;
    }

    public String getTipoResistencia() {
        return tipoResistencia;
    }

    public void setTipoResistencia(String tipoResistencia) {
        this.tipoResistencia = tipoResistencia;
    }

    public int getCantidad() {
        return cantidad;
    }

    public void setCantidad(int cantidad) {
        this.cantidad = cantidad;
    }

    public double getPrecioUnitario() {
        return precioUnitario;
    }

    public void setPrecioUnitario(double precioUnitario) {
        this.precioUnitario = precioUnitario;
    }
}