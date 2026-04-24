<!DOCTYPE html>
<html lang="pt-br">
<head>
<meta charset="UTF-8">
<title>FishTeck - Registrar Pescaria</title>
<style>
    body { background:#e3f2fd; font-family:Arial; text-align:center; padding:40px; }
    .caixa { width:260px; padding:10px; margin:8px; border-radius:8px; border:1px solid #999; }
    .botao { background:#0277bd; color:white; padding:10px 30px; border-radius:8px; text-decoration:none; }
</style>
</head>
<body>

<h1>Registrar Nova Pescaria</h1>

<form action="registrarPescaria" method="post">
    <input type="date" name="data" class="caixa" required><br>

    <select name="ponto" class="caixa" required>
        <option disabled selected>Selecione o Ponto</option>
        <!-- Preenchido pelo backend -->
    </select><br>

    <textarea name="anotacoes" placeholder="Observações da pescaria" class="caixa" rows="4"></textarea><br>

    <button class="botao">Salvar</button>
</form>

</body>
</html>
