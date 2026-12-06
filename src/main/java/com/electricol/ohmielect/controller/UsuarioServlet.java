package com.electricol.ohmielect.controller;

import com.electricol.ohmielect.dao.UsuarioDAO;
import com.electricol.ohmielect.model.Usuario;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Controlador web (GET y POST) del modulo de usuarios de OhmiElec.
 * Trazable a casos de uso e historias de usuario de gestion de usuarios.
 */
@WebServlet(name = "UsuarioServlet", urlPatterns = {"/UsuarioServlet"})
public class UsuarioServlet extends HttpServlet {

    private static final String VISTA_USUARIOS = "/usuarios.jsp";
    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String accion = request.getParameter("accion");

        if ("eliminar".equals(accion)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                boolean eliminado = usuarioDAO.eliminarPorId(id);
                if (eliminado) {
                    request.setAttribute("mensajeExito", "Usuario eliminado correctamente.");
                } else {
                    request.setAttribute("mensajeError", "No se encontró el usuario.");
                }
            } catch (NumberFormatException e) {
                request.setAttribute("mensajeError", "ID no válido.");
            }
        }

        cargarVista(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String nombre = request.getParameter("nombreCompleto");
        String correo = request.getParameter("correoElectronico");
        String rol = request.getParameter("rolSistema");
        boolean activo = request.getParameter("cuentaActiva") != null;

        if (nombre == null || nombre.trim().length() < 3) {
            request.setAttribute("mensajeError", "El nombre debe tener al menos 3 caracteres.");
            cargarVista(request, response);
            return;
        }
        if (correo == null || !correo.trim().matches("^[\\w.-]+@[\\w.-]+\\.[a-zA-Z]{2,}$")) {
            request.setAttribute("mensajeError", "Ingresa un correo electrónico válido.");
            cargarVista(request, response);
            return;
        }
        if (rol == null || rol.trim().isEmpty()) {
            request.setAttribute("mensajeError", "Selecciona un rol.");
            cargarVista(request, response);
            return;
        }
        if (usuarioDAO.existeCorreo(correo)) {
            request.setAttribute("mensajeError", "Ese correo ya está registrado.");
            cargarVista(request, response);
            return;
        }

        Usuario nuevo = new Usuario(0, nombre.trim(), correo.trim().toLowerCase(), rol.trim(), activo);
        usuarioDAO.guardar(nuevo);
        request.setAttribute("mensajeExito", "Usuario registrado correctamente.");
        cargarVista(request, response);
    }

    private void cargarVista(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Usuario> lista = usuarioDAO.listarTodos();
        request.setAttribute("listaUsuarios", lista);
        request.setAttribute("totalUsuarios", lista.size());
        request.getRequestDispatcher(VISTA_USUARIOS).forward(request, response);
    }
}