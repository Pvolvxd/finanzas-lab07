<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', sans-serif; background: #f5f5f5; }
        header { background: #333; color: white; padding: 1rem 2rem; display: flex; justify-content: space-between; align-items: center; }
        header h1 { font-size: 1.1rem; font-weight: 500; }
        header a { color: #ccc; text-decoration: none; font-size: 0.9rem; }
        header a:hover { color: white; }
        .container { max-width: 860px; margin: 3rem auto; padding: 0 1rem; }
        .welcome { margin-bottom: 2rem; }
        .welcome h2 { font-size: 1.3rem; color: #333; font-weight: 600; }
        .welcome p { color: #888; font-size: 0.9rem; margin-top: 0.3rem; }
        .grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 1.2rem; }
        .card { background: white; padding: 1.8rem; border-radius: 10px; box-shadow: 0 2px 8px rgba(0,0,0,0.07); text-decoration: none; color: #333; transition: all 0.2s; border-left: 4px solid #333; }
        .card:hover { box-shadow: 0 6px 16px rgba(0,0,0,0.12); transform: translateY(-2px); }
        .card .icon { font-size: 1.6rem; margin-bottom: 0.8rem; }
        .card h3 { font-size: 1rem; margin-bottom: 0.4rem; color: #222; }
        .card p { font-size: 0.83rem; color: #999; line-height: 1.4; }
        .card.entradas { border-left-color: #2e7d32; }
        .card.salidas { border-left-color: #c62828; }
        .card.consolidado { border-left-color: #1565c0; }
        .card.clientes { border-left-color: #6a1b9a; }
        footer { text-align: center; margin-top: 3rem; font-size: 0.8rem; color: #bbb; }
    </style>
</head>
<body>
    <header>
        <h1>💼 Finanzas App</h1>
        <a href="/logout">Cerrar sesión</a>
    </header>
    <div class="container">
        <div class="welcome">
            <h2>Panel de Control</h2>
            <p>Selecciona un módulo para gestionar tu información financiera.</p>
        </div>
        <div class="grid">
            <a href="/customers" class="card clientes">
                <div class="icon">👤</div>
                <h3>Clientes</h3>
                <p>Gestiona el registro de consumidores y su información de contacto.</p>
            </a>
            <a href="/entradas" class="card entradas">
                <div class="icon">📈</div>
                <h3>Entradas</h3>
                <p>Registra y consulta los ingresos por ventas, servicios y suscripciones.</p>
            </a>
            <a href="/salidas" class="card salidas">
                <div class="icon">📉</div>
                <h3>Salidas</h3>
                <p>Controla los gastos y egresos del negocio.</p>
            </a>
            <a href="/consolidado" class="card consolidado">
                <div class="icon">🧾</div>
                <h3>Consolidado</h3>
                <p>Visualiza la caja neta: Ingresos − Gastos en tiempo real.</p>
            </a>
        </div>
        <footer>Sistema de Gestión Financiera — Lab 07</footer>
    </div>
</body>
</html>