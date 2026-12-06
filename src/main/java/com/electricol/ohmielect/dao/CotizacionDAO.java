package com.electricol.ohmielect.dao;

import com.electricol.ohmielect.model.Cotizacion;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * Capa de acceso y gestion de cotizaciones en memoria para el modulo OhmiElec.
 */
public class CotizacionDAO {

    private static final List<Cotizacion> COTIZACIONES = new ArrayList<>();
    private static final AtomicInteger SECUENCIA_ID = new AtomicInteger(1);

    static {
        // Cotizacion inicial de ejemplo para visualizar la tabla al cargar
        COTIZACIONES.add(new Cotizacion(
                SECUENCIA_ID.getAndIncrement(),
                "Industrias del Sur S.A.S.",
                "Resistencia tubular blindada",
                10,
                45000.0
        ));
    }

    /**
     * Retorna todas las cotizaciones registradas.
     */
    public List<Cotizacion> listarTodas() {
        return Collections.unmodifiableList(COTIZACIONES);
    }

    /**
     * Registra una nueva cotizacion asignando ID consecutivo.
     */
    public void registrar(Cotizacion cotizacion) {
        if (cotizacion == null) {
            throw new IllegalArgumentException("La cotizacion no puede ser nula.");
        }
        cotizacion.setId(SECUENCIA_ID.getAndIncrement());
        COTIZACIONES.add(cotizacion);
    }

    /**
     * Elimina una cotizacion segun su ID.
     */
    public boolean eliminarPorId(int id) {
        return COTIZACIONES.removeIf(item -> item.getId() == id);
    }
}