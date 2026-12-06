<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.electricol.ohmielect.model.Usuario"%>
<%
    if (request.getAttribute("listaUsuarios") == null) {
        response.sendRedirect(request.getContextPath() + "/UsuarioServlet");
        return;
    }
    List<Usuario> listaUsuarios = (List<Usuario>) request.getAttribute("listaUsuarios");
    Integer totalUsuarios = (Integer) request.getAttribute("totalUsuarios");
    String mensajeExito = (String) request.getAttribute("mensajeExito");
    String mensajeError = (String) request.getAttribute("mensajeError");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>OhmiElec — Gestión de Usuarios</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f6f9; padding: 24px; }
        .caja { max-width: 900px; margin: 0 auto 20px; background: #fff; padding: 20px; border-radius: 8px; }
        .campo { margin-bottom: 12px; }
        label { display: block; font-weight: bold; margin-bottom: 4px; }
        input[type="text"], input[type="email"], select { width: 100%; padding: 8px; box-sizing: border-box; }
        .ok { background: #dcfce7; color: #166534; padding: 10px; border-radius: 5px; margin-bottom: 12px; }
        .err { background: #fee2e2; color: #991b1b; padding: 10px; border-radius: 5px; margin-bottom: 12px; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { border-bottom: 1px solid #ddd; padding: 8px; text-align: left; }
    </style>
</head>
<body>
<div class="caja">
    <h2>OhmiElec (Electricol) — Gestión de Usuarios</h2>

    <% if (mensajeExito != null) { %><div class="ok"><%= mensajeExito %></div><% } %>
    <% if (mensajeError != null) { %><div class="err"><%= mensajeError %></div><% } %>

    <form action="${pageContext.request.contextPath}/UsuarioServlet" method="post">
        <div class="campo">
            <label for="nombreCompleto">Nombre completo</label>
            <input type="text" id="nombreCompleto" name="nombreCompleto" required>
        </div>
        <div class="campo">
            <label for="correoElectronico">Correo electrónico</label>
            <input type="email" id="correoElectronico" name="correoElectronico" required>
        </div>
        <div class="campo">
            <label for="rolSistema">Rol</label>
            <select id="rolSistema" name="rolSistema" required>
                <option value="">Seleccione...</option>
                <option value="Administrador">Administrador</option>
                <option value="Cotizador">Cotizador</option>
                <option value="Soporte Técnico">Soporte Técnico</option>
            </select>
        </div>
        <div class="campo">
            <label><input type="checkbox" name="cuentaActiva" value="true" checked> Cuenta activa</label>
        </div>
        <button type="submit">Registrar usuario</button>
    </form>
</div>

<div class="caja">
    <h3>Usuarios registrados (<%= totalUsuarios != null ? totalUsuarios : 0 %>)</h3>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Correo</th>
                <th>Rol</th>
                <th>Estado</th>
                <th>Acción</th>
            </tr>
        </thead>
        <tbody>
            <% for (Usuario u : listaUsuarios) { %>
                <tr>
                    <td><%= u.getId() %></td>
                    <td><%= u.getNombreCompleto() %></td>
                    <td><%= u.getCorreoElectronico() %></td>
                    <td><%= u.getRolSistema() %></td>
                    <td><%= u.isCuentaActiva() ? "Activo" : "Inactivo" %></td>
                    <td>
                        <a href="${pageContext.request.contextPath}/UsuarioServlet?accion=eliminar&amp;id=<%= u.getId() %>">Eliminar</a>
                    </td>
                </tr>
            <% } %>
        </tbody>
    </table>
</div>
</body>
</html>
