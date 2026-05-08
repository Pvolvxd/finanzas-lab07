<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Nueva Entrada</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', sans-serif; background: #f5f5f5; }
        header { background: #333; color: white; padding: 1rem 2rem; display: flex; justify-content: space-between; align-items: center; }
        header a { color: #ccc; text-decoration: none; font-size: 0.9rem; }
        header a:hover { color: white; }
        .container { max-width: 480px; margin: 2rem auto; padding: 0 1rem; }
        h2 { font-size: 1.1rem; color: #333; margin-bottom: 1.5rem; }
        .card { background: white; padding: 2rem; border-radius: 8px; box-shadow: 0 2px 6px rgba(0,0,0,0.07); }
        label { display: block; font-size: 0.85rem; color: #666; margin-bottom: 0.3rem; }
        input, select { width: 100%; padding: 0.6rem 0.8rem; margin-bottom: 1.2rem; border: 1px solid #ddd; border-radius: 4px; font-size: 0.95rem; }
        button { width: 100%; padding: 0.7rem; background: #333; color: white; border: none; border-radius: 4px; cursor: pointer; font-size: 0.95rem; }
        button:hover { background: #555; }
    </style>
</head>
<body>
    <header>
        <span style="color:white; font-size:1rem;">Nueva Entrada</span>
        <a href="/entradas">← Volver</a>
    </header>
    <div class="container">
        <div class="card">
            <h2>Registrar Entrada</h2>
            <form method="post" action="/entradas/guardar">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                <label>Cliente</label>
                <input type="text" name="cliente" required/>
                <label>Monto</label>
                <input type="number" step="0.01" name="monto" required/>
                <label>Fecha</label>
                <input type="date" name="fecha" required/>
                <label>Categoría</label>
                <select name="categoria">
                    <c:forEach var="cat" items="${categorias}">
                        <option value="${cat}">${cat}</option>
                    </c:forEach>
                </select>
                <label>Estado</label>
                <select name="estado">
                    <c:forEach var="est" items="${estados}">
                        <option value="${est}">${est}</option>
                    </c:forEach>
                </select>
                <button type="submit">Guardar</button>
            </form>
        </div>
    </div>
</body>
</html>