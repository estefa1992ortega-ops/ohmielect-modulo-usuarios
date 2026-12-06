package com.electricol.ohmielect.model;

import java.io.Serializable;

public class Usuario implements Serializable {

    private int id;
    private String nombreCompleto;
    private String correoElectronico;
    private String rolSistema;
    private boolean cuentaActiva;

    public Usuario() {
    }

    public Usuario(int id, String nombreCompleto, String correoElectronico, String rolSistema, boolean cuentaActiva) {
        this.id = id;
        this.nombreCompleto = nombreCompleto;
        this.correoElectronico = correoElectronico;
        this.rolSistema = rolSistema;
        this.cuentaActiva = cuentaActiva;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getNombreCompleto() { return nombreCompleto; }
    public void setNombreCompleto(String nombreCompleto) { this.nombreCompleto = nombreCompleto; }

    public String getCorreoElectronico() { return correoElectronico; }
    public void setCorreoElectronico(String correoElectronico) { this.correoElectronico = correoElectronico; }

    public String getRolSistema() { return rolSistema; }
    public void setRolSistema(String rolSistema) { this.rolSistema = rolSistema; }

    public boolean isCuentaActiva() { return cuentaActiva; }
    public void setCuentaActiva(boolean cuentaActiva) { this.cuentaActiva = cuentaActiva; }
}