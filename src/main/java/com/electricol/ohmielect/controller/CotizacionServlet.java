package com.electricol.ohmielect.controller;

import com.electricol.ohmielect.dao.CotizacionDAO;
import com.electricol.ohmielect.model.Cotizacion;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Controlador web (GET y POST) del modulo de cotizaciones de OhmiElec.
 * Trazable a casos de uso, historias de usuario y prototipos de cotizaciones.
 */
@WebServlet(name = "CotizacionServlet", urlPatterns = {"/CotizacionServlet"})
public class CotizacionServlet extends HttpServlet {

    private static final String VISTA_COTIZACIONES = "/cotizaciones.jsp";
    private final CotizacionDAO cotizacionDAO = new CotizacionDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String accion = request.getParameter("accion");
        if ("eliminar".equals(accion)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                boolean eliminada = cotizacionDAO.eliminarPorId(id);
                request.setAttribute(
                        eliminada ? "mensajeExito" : "mensajeError",
                        eliminada ? "Cotizacion eliminada correctamente." : "No se encontro la cotizacion indicada."
                );
            } catch (NumberFormatException ex) {
                request.setAttribute("mensajeError", "El identificador de la cotizacion no es valido.");
            }
        }

        request.setAttribute("listaCotizaciones", cotizacionDAO.listarTodas());
        request.getRequestDispatcher(VISTA_COTIZACIONES).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String cliente = request.getParameter("cliente");
        String tipoResistencia = request.getParameter("tipoResistencia");
        String cantidadStr = request.getParameter("cantidad");
        String precioStr = request.getParameter("precioUnitario");

        if (cliente == null || cliente.trim().length() < 3
                || tipoResistencia == null || tipoResistencia.trim().isEmpty()) {
            request.setAttribute("mensajeError", "Ingrese un cliente valido (minimo 3 caracteres) y seleccione un tipo de resistencia.");
            request.setAttribute("listaCotizaciones", cotizacionDAO.listarTodas());
            request.getRequestDispatcher(VISTA_COTIZACIONES).forward(request, response);
            return;
        }

        try {
            int cantidad = Integer.parseInt(cantidadStr);
            double precioUnitario = Double.parseDouble(precioStr);

            if (cantidad <= 0 || precioUnitario <= 0) {
                request.setAttribute("mensajeError", "La cantidad y el precio unitario deben ser mayores a cero.");
                request.setAttribute("listaCotizaciones", cotizacionDAO.listarTodas());
                request.getRequestDispatcher(VISTA_COTIZACIONES).forward(request, response);
                return;
            }

            Cotizacion nueva = new Cotizacion(
                    0,
                    cliente.trim(),
                    tipoResistencia.trim(),
                    cantidad,
                    precioUnitario
            );
            cotizacionDAO.registrar(nueva);
            request.setAttribute("mensajeExito", "Cotizacion registrada correctamente en OhmiElec.");
        } catch (NumberFormatException ex) {
            request.setAttribute("mensajeError", "La cantidad y el precio unitario deben ser valores numericos validos.");
        }

        request.setAttribute("listaCotizaciones", cotizacionDAO.listarTodas());
        request.getRequestDispatcher(VISTA_COTIZACIONES).forward(request, response);
    }
}