<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Entradas</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', sans-serif; background: #f5f5f5; }
        header { background: #333; color: white; padding: 1rem 2rem; display: flex; justify-content: space-between; align-items: center; }
        header a { color: #ccc; text-decoration: none; font-size: 0.9rem; }
        header a:hover { color: white; }
        .container { max-width: 900px; margin: 2rem auto; padding: 0 1rem; }
        .top { display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.5rem; }
        h2 { font-size: 1.1rem; color: #333; }
        .btn { background: #333; color: white; padding: 0.5rem 1rem; border-radius: 4px; text-decoration: none; font-size: 0.9rem; }
        .btn:hover { background: #555; }
        table { width: 100%; background: white; border-radius: 8px; box-shadow: 0 2px 6px rgba(0,0,0,0.07); border-collapse: collapse; }
        th, td { padding: 0.8rem 1rem; text-align: left; font-size: 0.9rem; }
        th { border-bottom: 1px solid #eee; color: #666; font-weight: 500; }
        td { border-bottom: 1px solid #f5f5f5; }
        tr:last-child td { border-bottom: none; }
        a.delete { color: #e74c3c; text-decoration: none; font-size: 0.85rem; }
        a.delete:hover { text-decoration: underline; }
        .badge { padding: 0.2rem 0.6rem; border-radius: 20px; font-size: 0.8rem; }
        .cobrado { background: #e8f5e9; color: #2e7d32; }
        .pendiente { background: #fff3e0; color: #e65100; }
    </style>
</head>
<body>
    <header>
        <span style="color:white; font-size:1rem;">Entradas</span>
        <a href="/dashboard">← Dashboard</a>
    </header>
    <div class="container">
        <div class="top">
            <h2>Lista de Entradas</h2>
            <a href="/entradas/nuevo" class="btn">+ Nuevo</a>
        </div>
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Cliente</th>
                    <th>Monto</th>
                    <th>Fecha</th>
                    <th>Categoría</th>
                    <th>Estado</th>
                    <th>Acción</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="e" items="${entradas}">
                    <tr>
                        <td>${e.id}</td>
                        <td>${e.cliente}</td>
                        <td>S/ ${e.monto}</td>
                        <td>${e.fecha}</td>
                        <td>${e.categoria}</td>
                        <td>
                            <span class="badge ${e.estado}">${e.estado}</span>
                        </td>
                        <td><a href="/entradas/eliminar/${e.id}" class="delete">Eliminar</a></td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>