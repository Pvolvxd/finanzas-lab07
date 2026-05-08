<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Consolidado</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', sans-serif; background: #f5f5f5; }
        header { background: #333; color: white; padding: 1rem 2rem; display: flex; justify-content: space-between; align-items: center; }
        header a { color: #ccc; text-decoration: none; font-size: 0.9rem; }
        header a:hover { color: white; }
        .container { max-width: 480px; margin: 3rem auto; padding: 0 1rem; }
        h2 { font-size: 1.1rem; color: #333; margin-bottom: 1.5rem; }
        .card { background: white; padding: 2rem; border-radius: 8px; box-shadow: 0 2px 6px rgba(0,0,0,0.07); }
        .row { display: flex; justify-content: space-between; padding: 0.8rem 0; border-bottom: 1px solid #f0f0f0; font-size: 0.95rem; }
        .row:last-child { border-bottom: none; }
        .row span:first-child { color: #666; }
        .row span:last-child { font-weight: 500; color: #333; }
        .neta { margin-top: 1rem; padding: 1rem; border-radius: 6px; display: flex; justify-content: space-between; font-size: 1rem; }
        .positiva { background: #e8f5e9; color: #2e7d32; }
        .negativa { background: #ffebee; color: #c62828; }
    </style>
</head>
<body>
    <header>
        <span style="color:white; font-size:1rem;">Consolidado</span>
        <a href="/dashboard">← Dashboard</a>
    </header>
    <div class="container">
        <div class="card">
            <h2>Resumen Financiero</h2>
            <div class="row">
                <span>Total Ingresos</span>
                <span>S/ ${consolidado.totalIngresos}</span>
            </div>
            <div class="row">
                <span>Total Gastos</span>
                <span>S/ ${consolidado.totalGastos}</span>
            </div>
            <div class="neta ${consolidado.cajaNeta >= 0 ? 'positiva' : 'negativa'}">
                <span>Caja Neta</span>
                <span>S/ ${consolidado.cajaNeta}</span>
            </div>
        </div>
    </div>
</body>
</html>