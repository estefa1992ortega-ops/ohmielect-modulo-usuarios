<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.electricol.ohmielect.model.Cotizacion"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>OhmiElec (Electricol) — Gestión de Cotizaciones</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 30px; background: #f5f7fa; }
        .card { background: #fff; padding: 20px; border-radius: 8px; margin-bottom: 20px; max-width: 860px; }
        nav { margin: 10px 0 18px 0; padding-bottom: 10px; border-bottom: 1px solid #e0e0e0; }
        nav a { margin-right: 16px; font-weight: bold; text-decoration: none; color: #1565c0; }
        label { display: block; margin-top: 10px; font-weight: bold; }
        input, select { width: 100%; padding: 8px; margin-top: 4px; box-sizing: border-box; }
        button { margin-top: 14px; padding: 10px 16px; cursor: pointer; }
        table { width: 100%; border-collapse: collapse; margin-top: 12px; }
        th, td { border-bottom: 1px solid #e0e0e0; padding: 8px; text-align: left; }
        .ok { color: #1b5e20; font-weight: bold; margin-top: 10px; }
        .err { color: #b71c1c; font-weight: bold; margin-top: 10px; }
    </style>
</head>
<body>
    <div class="card">
        <h2>OhmiElec (Electricol) — Gestión de Cotizaciones</h2>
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

        <form action="CotizacionServlet" method="post">
            <label for="cliente">Cliente / Empresa</label>
            <input type="text" id="cliente" name="cliente" required>

            <label for="tipoResistencia">Tipo de resistencia</label>
            <select id="tipoResistencia" name="tipoResistencia" required>
                <option value="">Seleccione...</option>
                <option value="Resistencia tubular blindada">Resistencia tubular blindada</option>
                <option value="Resistencia banda mica">Resistencia banda mica</option>
                <option value="Resistencia cartucho">Resistencia cartucho</option>
            </select>

            <label for="cantidad">Cantidad</label>
            <input type="number" id="cantidad" name="cantidad" min="1" required>

            <label for="precioUnitario">Precio unitario (COP)</label>
            <input type="number" id="precioUnitario" name="precioUnitario" step="0.01" min="1" required>

            <button type="submit">Registrar cotización</button>
        </form>
    </div>

    <div class="card">
        <%
            List<Cotizacion> lista = (List<Cotizacion>) request.getAttribute("listaCotizaciones");
            int total = (lista != null) ? lista.size() : 0;
        %>
        <h3>Cotizaciones registradas (<%= total %>)</h3>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Cliente</th>
                    <th>Tipo de resistencia</th>
                    <th>Cantidad</th>
                    <th>Precio unitario</th>
                    <th>Subtotal</th>
                    <th>Acción</th>
                </tr>
            </thead>
            <tbody>
                <% if (lista != null) {
                    for (Cotizacion c : lista) { %>
                <tr>
                    <td><%= c.getId() %></td>
                    <td><%= c.getCliente() %></td>
                    <td><%= c.getTipoResistencia() %></td>
                    <td><%= c.getCantidad() %></td>
                    <td><%= c.getPrecioUnitario() %></td>
                    <td><%= c.calcularSubtotal() %></td>
                    <td>
                        <a href="CotizacionServlet?accion=eliminar&id=<%= c.getId() %>">Eliminar</a>
                    </td>
                </tr>
                <%  }
                } %>
            </tbody>
        </table>
    </div>
</body>
</html>