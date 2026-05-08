<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Clientes</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', sans-serif; background: #f5f5f5; }
        header { background: #333; color: white; padding: 1rem 2rem; display: flex; justify-content: space-between; align-items: center; }
        header a { color: #ccc; text-decoration: none; font-size: 0.9rem; }
        header a:hover { color: white; }
        .container { max-width: 800px; margin: 2rem auto; padding: 0 1rem; }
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
    </style>
</head>
<body>
    <header>
        <span style="color:white; font-size:1rem;">Clientes</span>
        <a href="/dashboard">← Dashboard</a>
    </header>
    <div class="container">
        <div class="top">
            <h2>Lista de Clientes</h2>
            <a href="/customers/nuevo" class="btn">+ Nuevo</a>
        </div>
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Nombre</th>
                    <th>Email</th>
                    <th>Teléfono</th>
                    <th>Acción</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="c" items="${customers}">
                    <tr>
                        <td>${c.id}</td>
                        <td>${c.nombre}</td>
                        <td>${c.email}</td>
                        <td>${c.telefono}</td>
                        <td><a href="/customers/eliminar/${c.id}" class="delete">Eliminar</a></td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>