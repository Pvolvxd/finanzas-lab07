<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', sans-serif; background: #f5f5f5; display: flex; justify-content: center; align-items: center; height: 100vh; }
        .card { background: white; padding: 2rem; width: 320px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        h2 { margin-bottom: 1.5rem; font-size: 1.2rem; color: #333; }
        input { width: 100%; padding: 0.6rem 0.8rem; margin-bottom: 1rem; border: 1px solid #ddd; border-radius: 4px; font-size: 0.95rem; }
        button { width: 100%; padding: 0.7rem; background: #333; color: white; border: none; border-radius: 4px; cursor: pointer; font-size: 0.95rem; }
        button:hover { background: #555; }
        .error { color: red; font-size: 0.85rem; margin-bottom: 1rem; }
    </style>
</head>
<body>
    <div class="card">
        <h2>Iniciar Sesión</h2>
        <% if (request.getParameter("error") != null) { %>
            <p class="error">Usuario o contraseña incorrectos.</p>
        <% } %>
        <form method="post" action="/login">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            <input type="text" name="username" placeholder="Usuario" required/>
            <input type="password" name="password" placeholder="Contraseña" required/>
            <button type="submit">Entrar</button>
        </form>
    </div>
</body>
</html>