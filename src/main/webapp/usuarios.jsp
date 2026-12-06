<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.electricol.ohmielect.model.Usuario"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>OhmiElec (Electricol) — Gestión de Usuarios</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 30px; background: #f5f7fa; }
        .card { background: #fff; padding: 20px; border-radius: 8px; margin-bottom: 20px; max-width: 860px; }
        nav { margin: 10px 0 18px 0; padding-bottom: 10px; border-bottom: 1px solid #e0e0e0; }
        nav a { margin-right: 16px; font-weight: bold; text-decoration: none; color: #1565c0; }
        label { display: block; margin-top: 10px; font-weight: bold; }
        input, select { width: 100%; padding: 8px; margin-top: 4px; box-sizing: border-box; }
        input[type="checkbox"] { width: auto; margin-right: 6px; }
        .check-row { display: flex; align-items: center; margin-top: 12px; }
        .check-row label { margin: 0; font-weight: normal; }
        button { margin-top: 14px; padding: 10px 16px; cursor: pointer; }
        table { width: 100%; border-collapse: collapse; margin-top: 12px; }
        th, td { border-bottom: 1px solid #e0e0e0; padding: 8px; text-align: left; }
        .ok { color: #1b5e20; font-weight: bold; margin-top: 10px; }
        .err { color: #b71c1c; font-weight: bold; margin-top: 10px; }
    </style>
</head>
<body>
    <div class="card">
        <h2>OhmiElec (Electricol) — Gestión de Usuarios</h2>
        <nav>
            <a href="UsuarioServlet">Gestión de Usuarios</a>
            <a href="CotizacionServlet">Gestión de Cotizaciones</a>
        </nav>

        <% if (request.getAttribute("mensajeExito") != null) { %>
            <p class="ok"><%= request.getAttribute("mensajeExito") %></p>
        <% } %>
        <% if (request.getAttribute("mensajeError") != null) { %>
            <p class="err"><%= request.getAttribute("mensajeError") %></p>
        <% } %>

        <form action="UsuarioServlet" method="post">
            <label for="nombreCompleto">Nombre completo</label>
            <input type="text" id="nombreCompleto" name="nombreCompleto" required>

            <label for="correoElectronico">Correo electrónico</label>
            <input type="email" id="correoElectronico" name="correoElectronico" required>

            <label for="rolSistema">Rol en el sistema</label>
            <select id="rolSistema" name="rolSistema" required>
                <option value="">Seleccione...</option>
                <option value="Administrador">Administrador</option>
                <option value="Cotizador">Cotizador</option>
                <option value="Supervisor">Supervisor</option>
            </select>

            <div class="check-row">
                <input type="checkbox" id="cuentaActiva" name="cuentaActiva" checked>
                <label for="cuentaActiva">Cuenta activa</label>
            </div>

            <button type="submit">Registrar usuario</button>
        </form>
    </div>

    <div class="card">
        <%
            List<Usuario> lista = (List<Usuario>) request.getAttribute("listaUsuarios");
            Integer totalAttr = (Integer) request.getAttribute("totalUsuarios");
            int total = (totalAttr != null) ? totalAttr : ((lista != null) ? lista.size() : 0);
        %>
        <h3>Usuarios registrados (<%= total %>)</h3>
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
                <% if (lista != null) {
                    for (Usuario u : lista) { %>
                <tr>
                    <td><%= u.getId() %></td>
                    <td><%= u.getNombreCompleto() %></td>
                    <td><%= u.getCorreoElectronico() %></td>
                    <td><%= u.getRolSistema() %></td>
                    <td><%= u.isCuentaActiva() ? "Activo" : "Inactivo" %></td>
                    <td>
                        <a href="UsuarioServlet?accion=eliminar&id=<%= u.getId() %>">Eliminar</a>
                    </td>
                </tr>
                <%  }
                } %>
            </tbody>
        </table>
    </div>
</body>
</html>