

<!DOCTYPE html>
<html lang="pt-br">
<head>
<meta charset="UTF-8">
<title>Novo cadastro - FishTeck</title>
<link rel="icon" href="imagens/phone.png">
<style>
    body {
        background: linear-gradient(180deg, #b3e5fc, #e1f5fe);
        font-family: Arial, sans-serif;
        text-align: center;
        padding: 40px;
        margin: 0;
    }

    h1 {
        color: #01579b;
        margin-bottom: 20px;
    }

    .container {
        background: white;
        width: 330px;
        margin: auto;
        padding: 25px;
        border-radius: 12px;
        box-shadow: 0 6px 20px rgba(0,0,0,0.12);
    }

    .Caixa1 {
        width: 90%;
        padding: 12px;
        margin: 8px 0;
        border: 1px solid #90a4ae;
        border-radius: 8px;
        font-size: 15px;
    }

    .Botao1 {
        display: inline-block;
        margin-top: 15px;
        width: 95%;
        padding: 12px;
        background: #0288d1;
        color: white;
        border-radius: 8px;
        font-size: 17px;
        font-weight: bold;
        text-decoration: none;
        cursor: pointer;
        border: none;
    }

    .Botao1:hover {
        background: #0277bd;
    }
</style>
</head>
<body>

    <h1>Criar novo cadastro</h1>

    <div class="container">
        <form name="frmContato" action="insert">
            <input type="text" name="nome" placeholder="Nome" class="Caixa1"><br>
            <input type="text" name="fone" placeholder="Telefone" class="Caixa1"><br>
            <input type="email" name="email" placeholder="E-mail" class="Caixa1"><br>
            <input type="password" name="senha" placeholder="Senha" class="Caixa1"><br>

            <input type="button" value="Adicionar" class="Botao1" onclick="validar()">
        	<a href="inicio" class="botao">Voltar</a>
        </form>
    </div>

<script src="scripts/validador.js"></script>
</body>
</html>
