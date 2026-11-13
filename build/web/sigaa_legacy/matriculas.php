<?php
require_once 'config.php';

$id = $_GET['id'] ?? '';
$resultado = [];
$erro = '';

if ($id !== '') {
    // ATENÇÃO: consulta vulnerável a SQL Injection — concatenação direta.
    $query = "SELECT id, aluno, matricula, mencao, disciplina FROM matriculas WHERE id = '$id'";
    $res = $conn->query($query);

    if ($res) {
        while ($row = $res->fetch_assoc()) {
            $resultado[] = $row;
        }
    } else {
        $erro = "Erro na consulta: " . $conn->error;
    }
}
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8">
<title>Resultado da Consulta - SIGAA</title>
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
    .main-container {
        display: flex;
        justify-content: center;
        margin-top: 40px;
    }
    .painel {
        background-color: #ffffff;
        width: 700px;
        padding: 30px 40px;
        border-radius: 8px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.05);
    }
    table {
        border-collapse: collapse;
        width: 100%;
        margin-top: 15px;
    }
    th, td {
        border: 1px solid #dce2e8;
        padding: 10px;
        text-align: left;
        font-size: 14px;
    }
    th {
        background-color: #f8f9fa;
        color: #004a80;
    }
    .erro {
        color: #c0392b;
        text-align: center;
    }
    .voltar {
        display: inline-block;
        margin-top: 20px;
        color: #004a80;
        text-decoration: none;
    }
</style>
</head>
<body>
    <header class="header">SIGAA</header>

    <div class="main-container">
        <div class="painel">
            <h2 style="color:#004a80;">Resultado da Consulta</h2>

            <?php if ($erro): ?>
                <p class="erro"><?php echo htmlspecialchars($erro); ?></p>
            <?php elseif (empty($resultado)): ?>
                <p class="erro">Nenhum registro encontrado.</p>
            <?php else: ?>
                <table>
                    <tr><th>ID</th><th>Aluno</th><th>Matrícula</th><th>Menção</th><th>Disciplina</th></tr>
                    <?php foreach ($resultado as $row): ?>
                        <tr>
                            <td><?php echo htmlspecialchars($row['id']); ?></td>
                            <td><?php echo htmlspecialchars($row['aluno']); ?></td>
                            <td><?php echo htmlspecialchars($row['matricula']); ?></td>
                            <td><?php echo htmlspecialchars($row['mencao']); ?></td>
                            <td><?php echo htmlspecialchars($row['disciplina']); ?></td>
                        </tr>
                    <?php endforeach; ?>
                </table>
            <?php endif; ?>

            <a class="voltar" href="index.php">← Nova consulta</a>
        </div>
    </div>
</body>
</html>