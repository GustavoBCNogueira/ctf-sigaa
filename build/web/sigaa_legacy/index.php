<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8">
<meta name="generator" content="SIGAA-Legado Framework v1.2.3">
<title>SIGAA - Módulo de Contingência</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        margin: 0;
        background-color: #e9edf2;
        color: #333;
    }
    .header {
        background-color: #ffffff;
        padding: 20px 40px;
        border-bottom: 3px solid #c0392b;
        font-weight: bold;
        color: #004a80;
        font-size: 20px;
    }
    .banner {
        background-color: #fde8e8;
        border-bottom: 1px solid #f0b8b8;
        color: #c0392b;
        text-align: center;
        padding: 10px;
        font-size: 14px;
    }
    .main-container {
        display: flex;
        justify-content: center;
        margin-top: 40px;
    }
    .painel {
        background-color: #ffffff;
        width: 420px;
        padding: 30px 40px;
        border-radius: 8px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.05);
    }
    .painel h2 {
        color: #004a80;
        font-size: 18px;
        margin-bottom: 20px;
    }
    .form-group {
        margin-bottom: 20px;
    }
    .form-group label {
        display: block;
        color: #555;
        margin-bottom: 8px;
        font-size: 14px;
    }
    .form-group input {
        width: 100%;
        padding: 12px;
        border: 1px solid #ced4da;
        border-radius: 4px;
        font-size: 14px;
        box-sizing: border-box;
    }
    .btn-consultar {
        background-color: #004a80;
        color: #ffffff;
        border: none;
        padding: 10px 30px;
        font-size: 16px;
        font-weight: bold;
        border-radius: 20px;
        cursor: pointer;
    }
    .btn-consultar:hover {
        background-color: #003666;
    }
</style>
</head>
<body>
    <header class="header">SIGAA</header>
    <div class="banner">Sistema operando em modo de contingência devido à matrícula extraordinária.</div>

    <div class="main-container">
        <div class="painel">
            <h2>Consulta de Matrículas</h2>
            <form method="GET" action="matriculas.php">
                <div class="form-group">
                    <label for="id">ID da matrícula:</label>
                    <input type="text" id="id" name="id" placeholder="Ex: 4" required>
                </div>
                <button type="submit" class="btn-consultar">CONSULTAR</button>
            </form>
        </div>
    </div>
</body>
</html>