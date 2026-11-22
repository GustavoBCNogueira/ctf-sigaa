<?php
session_start();

// Credenciais do professor — obtidas pelo jogador via esteganografia
// na imagem do mural + crack do hash extraído.
define('PROFESSOR_LOGIN', 'professor.silva');
define('PROFESSOR_SENHA', 'professor123');

$erro = '';
$sucesso = false;

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $usuario = $_POST['usuario'] ?? '';
    $senha   = $_POST['senha'] ?? '';

    if ($usuario === PROFESSOR_LOGIN && $senha === PROFESSOR_SENHA) {
        $sucesso = true;
    } else {
        $erro = 'Usuário ou senha inválidos.';
    }
}
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>SIGAA - Autenticação Integrada</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        margin: 0;
        padding: 0;
        background-color: #e9edf2;
        color: #333;
    }

    .header {
        background-color: #ffffff;
        padding: 20px 40px;
        display: flex;
        align-items: center;
        border-bottom: 3px solid #005a9c;
    }
    .header-logo {
        display: flex;
        align-items: center;
        font-size: 20px;
        color: #555;
    }
    .sigaa-logo-text {
        font-weight: bold;
        color: #004a80;
        font-size: 24px;
        margin-right: 15px;
    }
    .header-separator {
        border-left: 2px solid #ccc;
        height: 25px;
        margin-right: 15px;
    }

    .systems-bar {
        background-color: #f8f9fa;
        display: flex;
        justify-content: center;
        padding: 10px;
        border-bottom: 1px solid #dce2e8;
        flex-wrap: wrap;
        gap: 10px;
    }
    .system-item {
        background-color: #fff;
        border: 1px solid #c8d4e0;
        padding: 10px 15px;
        display: flex;
        align-items: center;
        font-size: 14px;
        font-weight: bold;
        color: #004a80;
        width: 150px;
        justify-content: center;
        text-align: center;
    }
    .system-item span {
        display: block;
        font-size: 11px;
        color: #666;
        font-weight: normal;
    }

    .main-container {
        display: flex;
        flex-direction: column;
        align-items: center;
        margin-top: 20px;
        position: relative;
    }

    .portal-title {
        color: #004a80;
        font-weight: bold;
        font-size: 16px;
        margin-bottom: 20px;
    }

    .content-wrapper {
        display: flex;
        justify-content: center;
        align-items: flex-start;
        gap: 30px;
        width: 100%;
        max-width: 1000px;
    }

    .login-box {
        background-color: #ffffff;
        width: 400px;
        padding: 30px 40px;
        border-radius: 8px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.05);
        display: flex;
        flex-direction: column;
        align-items: center;
    }

    .login-title {
        color: #92a2b5;
        font-size: 18px;
        font-weight: bold;
        letter-spacing: 2px;
        margin-bottom: 30px;
    }

    .form-group {
        width: 100%;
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
        color: #555;
    }

    .form-group input:focus {
        outline: none;
        border-color: #005a9c;
    }

    .btn-entrar {
        background-color: #004a80;
        color: #ffffff;
        border: none;
        padding: 10px 30px;
        font-size: 16px;
        font-weight: bold;
        border-radius: 20px;
        cursor: pointer;
        display: flex;
        align-items: center;
        gap: 10px;
        margin-top: 10px;
    }

    .btn-entrar:hover {
        background-color: #003666;
    }

    .links-area {
        margin-top: 25px;
        text-align: center;
        font-size: 13px;
        line-height: 1.8;
    }

    .links-area a {
        color: #004a80;
        text-decoration: none;
    }

    .links-area a:hover {
        text-decoration: underline;
    }

    .links-area strong {
        color: #004a80;
    }

    .mural-box {
        background-color: #fff9d6;
        border: 1px solid #f0e68c;
        padding: 15px;
        border-radius: 4px;
        width: 300px;
        color: #555;
        font-size: 13px;
        line-height: 1.5;
        box-shadow: 0 2px 5px rgba(0,0,0,0.02);
        text-align: center;
    }
    .mural-box img {
        width: 100%;
        border-radius: 4px;
        margin-bottom: 10px;
    }

    .crash {
        color: #c0392b;
        font-weight: bold;
        margin-top: 15px;
        text-align: center;
    }
    .erro {
        color: #c0392b;
        font-size: 13px;
        margin-top: 10px;
    }
</style>
</head>
<body>

    <header class="header">
        <div class="header-logo">
            <span class="sigaa-logo-text">SIGAA</span>
            <div class="header-separator"></div>
            <span>SISTEMA INTEGRADO DE GESTÃO ACADÊMICA</span>
        </div>
    </header>

    <div class="systems-bar">
        <div class="system-item" style="border-top: 3px solid #005a9c;">SIGAA<br><span>(Acadêmico)</span></div>
        <div class="system-item">SIGRH<br><span>(R. Humanos)</span></div>
        <div class="system-item">SIPAC<br><span>(Administrativo)</span></div>
        <div class="system-item">SIGAdmin<br><span>(Administração)</span></div>
    </div>

    <div class="main-container">
        <div class="portal-title">Portal SIG: Manuais, Tutoriais e Informações</div>

        <div class="content-wrapper">
            <div class="login-box">
                <div class="login-title">AUTENTICAÇÃO INTEGRADA</div>

                <?php if ($sucesso): ?>
                    <p><strong>Login efetuado com sucesso.</strong></p>
                    <p>⚠️ Começou a matrícula extraordinária!</p>
                    <p class="crash">O sistema apresentou instabilidade e foi redirecionado para o módulo de contingência.</p>
                    <meta http-equiv="refresh" content="3;url=../sigaa_legacy/index.php">
                    <p><a href="../sigaa_legacy/index.php">Clique aqui se não for redirecionado</a></p>
                <?php else: ?>
                    <form action="" method="POST" style="width: 100%;">
                        <div class="form-group">
                            <label for="username">Nome de usuário:</label>
                            <input type="text" id="username" name="usuario" placeholder="Digite seu login" required>
                        </div>

                        <div class="form-group">
                            <label for="password">Senha:</label>
                            <input type="password" id="password" name="senha" placeholder="Digite sua senha" required>
                        </div>

                        <div style="display: flex; justify-content: center;">
                            <button type="submit" class="btn-entrar">ENTRAR &gt;</button>
                        </div>
                    </form>

                    <?php if ($erro): ?>
                        <p class="erro"><?php echo htmlspecialchars($erro); ?></p>
                    <?php endif; ?>

                    <div class="links-area">
                        <strong>Aluno</strong>, <a href="#">cadastre-se aqui</a><br>
                        <strong>Servidor</strong>, <a href="#">cadastre-se aqui</a><br>
                        <a href="#">Esqueceu a senha?</a><br>
                        <a href="#">Esqueceu o login?</a>
                    </div>
                <?php endif; ?>
            </div>

            <!-- Mural de avisos da coordenação (contém a imagem com o hash embutido) -->
            <div class="mural-box">
                <img src="assets/mural.jpg" alt="Mural de avisos da coordenação">
                Mural de Avisos da Coordenação — atualizado recentemente.
            </div>
            <!--
            NOTAS DO DEV:
              SELECT m.id, u.nome, u.username, t.disciplina
              FROM monitor m
              JOIN aluno a   ON m.aluno_id = a.id
              JOIN usuario u ON a.usuario_id = u.id
              JOIN turma t   ON m.turma_id = t.id
              WHERE t.id = '$id'

            SANITIZAR CAMPO $id
            -->
        </div>
    </div>

</body>
</html>