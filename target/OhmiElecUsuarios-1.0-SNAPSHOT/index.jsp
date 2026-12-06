<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>OhmiElec (Electricol) — Módulos Web</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 30px; background: #f5f7fa; }
        .card { background: #fff; padding: 24px; border-radius: 8px; max-width: 640px; }
        .btn { display: inline-block; margin-top: 12px; margin-right: 12px; padding: 10px 16px; background: #1565c0; color: #fff; text-decoration: none; border-radius: 4px; }
    </style>
</head>
<body>
    <div class="card">
        <h2>OhmiElec (Electricol) — Sistema Web Integrado</h2>
        <nav style="margin: 10px 0 18px 0; padding-bottom: 10px; border-bottom: 1px solid #e0e0e0;">
    <a href="UsuarioServlet" style="margin-right: 16px; font-weight: bold; text-decoration: none; color: #1565c0;">Gestión de Usuarios</a>
    <a href="CotizacionServlet" style="font-weight: bold; text-decoration: none; color: #1565c0;">Gestión de Cotizaciones</a>
</nav>
        <p>Seleccione el módulo que desea administrar:</p>
        <a class="btn" href="UsuarioServlet">Gestión de Usuarios</a>
        <a class="btn" href="CotizacionServlet">Gestión de Cotizaciones</a>
    </div>
</body>
</html>