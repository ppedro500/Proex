<!DOCTYPE html>
<html lang="pt-br">
<head>
<meta charset="UTF-8">
<title>FishTeck - Equipamentos</title>
<link rel="icon" href="imagens/pesca1.png">

<style>
    body { background:#e3f2fd; font-family:Arial; text-align:center; padding:40px; }
    .caixa { width:260px; padding:10px; margin:8px; border-radius:8px; border:1px solid #999; }
    .botao { background:#0277bd; color:white; padding:10px 30px; border-radius:8px; text-decoration:none; }
</style>
</head>
<body>

<h1>Cadastro de Equipamentos</h1>
<img src="imagens/gear.png" alt="Logo da FishTeck" class="logo">
<form action="salvarEquip" method="post">
    <input type="text" name="nome" placeholder="Nome do equipamento" class="caixa" required><br>
    <input type="text" name="categoria" placeholder="Categoria (ex: vara, isca...)" class="caixa" required><br>
    <input type="text" name="marca" placeholder="Marca" class="caixa"><br>
    <textarea name="descricao" placeholder="Descrição" class="caixa" rows="4"></textarea><br>

    <button class="botao">Salvar</button>
</form>

</body>
</html>
