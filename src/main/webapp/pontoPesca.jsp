<!DOCTYPE html>
<html lang="pt-br">
<head>
<meta charset="UTF-8">
<title>FishTeck - Pontos de Pesca</title>
<link rel="icon" href="imagens/pesca1.png">
<style>
    body { background:#e3f2fd; font-family:Arial; text-align:center; padding:40px; }
    .caixa { width:250px; padding:10px; margin:8px; border-radius:8px; border:1px solid #999; }
    .botao { background:#0277bd; color:white; padding:10px 30px; border-radius:8px; text-decoration:none; }
</style>
</head>
<body>

<h1>Cadastro de Pontos de Pesca</h1>

<form action="registrarPonto" method="post">
    <input type="text" name="nome" placeholder="Nome do local" class="caixa" required><br>
    <input type="text" name="cidade" placeholder="Cidade" class="caixa"><br>
    <input type="text" name="latitude" placeholder="Latitude" class="caixa"><br>
    <input type="text" name="longitude" placeholder="Longitude" class="caixa"><br>

    <select name="agua" class="caixa">
        <option value="Doce">Água Doce</option>
        <option value="Salgada">Água Salgada</option>
    </select><br>

    <button class="botao">Salvar</button>
</form>

</body>
</html>
