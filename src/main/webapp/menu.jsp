<!DOCTYPE html>
<html lang="pt-br">
<head>
<meta charset="UTF-8">
<title>FishTeck - Menu</title>
<link rel="icon" href="imagens/pesca1.png">

<style>
    body {
        background: linear-gradient(180deg, #81d4fa, #e1f5fe);
        font-family: Arial, sans-serif;
        text-align: center;
        padding: 40px;
        margin: 0;
    }

    h1 {
        color: #01579b;
        margin-bottom: 25px;
        font-size: 28px;
    }

    .container {
        background: white;
        width: 330px;
        margin: auto;
        padding: 25px;
        border-radius: 12px;
        box-shadow: 0 6px 20px rgba(0,0,0,0.15);
    }

    .logo {
        width: 120px;
        margin-bottom: 20px;
    }

    .btn {
        display: block;
        width: 90%;
        margin: 12px auto;
        padding: 14px;
        background: #0288d1;
        color: white;
        text-decoration: none;
        border-radius: 8px;
        font-size: 17px;
        font-weight: bold;
        transition: 0.2s;
    }

    .btn:hover {
        background: #0277bd;
        transform: scale(1.03);
    }

    .btn-red {
        background: #e53935;
    }

    .btn-red:hover {
        background: #c62828;
    }
</style>
</head>
<body>

    <h1>FishTeck - Menu Principal</h1>

    <div class="container">
        <img src="imagens/pesca2.png" alt="Logo FishTeck" class="logo">

        
        <a href="pontos" class="btn">Pontos de Pesca</a>
        <a href="equipamentos" class="btn">Equipamentos</a>
        <a href="pescarias" class="btn">Registrar Pescaria</a>
        
        <a href="inicio.html" class="btn btn-red">Sair</a>
    </div>

</body>
</html>
