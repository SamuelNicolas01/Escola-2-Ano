<?php

require 'conexao.php';

function mascaraCPF($cpf) {
    return preg_replace("/(\d{3})(\d{3})(\d{3})(\d{2})/", "$1.$2.$3-$4", $cpf);
}

function mascaraTelefone($tel) {
    if (strlen($tel) == 11) {
        return preg_replace("/(\d{2})(\d{5})(\d{4})/", "($1) $2-$3", $tel);
    }
    return preg_replace("/(\d{2})(\d{4})(\d{4})/", "($1) $2-$3", $tel);
}

function mascaraRG($rg) {
    return preg_replace("/(\d{2})(\d{3})(\d{3})(\d{1})/", "$1.$2.$3-$4", $rg);
}

$nome = trim($_GET["fnome"] ?? "");
$data = $_GET["fdata"] ?? "";

$sql = "SELECT * FROM Visitante WHERE 1=1";
$params = [];

if ($nome != "") {
    $sql .= " AND nome LIKE :nome";
    $params[':nome'] = "%" . $nome . "%";
}

if ($data != "") {
    $sql .= " AND DATE(dt_hora) = :data";
    $params[':data'] = $data;
}

$sql .= " ORDER BY dt_hora DESC";

$stmt = $pdo->prepare($sql);
$stmt->execute($params);
$visitantes = $stmt->fetchAll();

?>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Pesquisar Visitantes</title>
    <style>
        .grid {
            display: grid;
            grid-template-columns: 50px 1fr 1fr 130px 120px 130px 110px 150px;
            border: 1px solid black;
        }
        .grid div {
            padding: 6px;
            border: 1px solid #ccc;
        }
        .titulo {
            font-weight: bold;
            background-color: #ddd;
        }
    </style>
</head>
<body>

    <h1>PESQUISAR VISITANTES</h1>

    <form action="pesquisa.php" method="get">
        <label for="fnome">Nome</label>
        <input type="text" name="fnome" id="fnome" value="<?= htmlspecialchars($nome, ENT_QUOTES, 'UTF-8') ?>">

        <label for="fdata">Data da visita</label>
        <input type="date" name="fdata" id="fdata" value="<?= htmlspecialchars($data, ENT_QUOTES, 'UTF-8') ?>">

        <input type="submit" value="Pesquisar">
        <a href="pesquisa.php">Limpar</a>
    </form>

    <br>

    <?php if (count($visitantes) == 0) { ?>

        <p>Nenhum visitante encontrado.</p>

    <?php } else { ?>

        <div class="grid">
            <div class="titulo">ID</div>
            <div class="titulo">Nome</div>
            <div class="titulo">Endereço</div>
            <div class="titulo">Telefone</div>
            <div class="titulo">RG</div>
            <div class="titulo">CPF</div>
            <div class="titulo">Nascimento</div>
            <div class="titulo">Data e Hora</div>

            <?php foreach ($visitantes as $v) { ?>
                <div><?= $v['idVisitante'] ?></div>
                <div><?= htmlspecialchars($v['nome'], ENT_QUOTES, 'UTF-8') ?></div>
                <div><?= htmlspecialchars($v['endereco'], ENT_QUOTES, 'UTF-8') ?></div>
                <div><?= mascaraTelefone($v['telefone']) ?></div>
                <div><?= mascaraRG($v['rg']) ?></div>
                <div><?= mascaraCPF($v['cpf']) ?></div>
                <div><?= date('d/m/Y', strtotime($v['dt_nasc'])) ?></div>
                <div><?= date('d/m/Y H:i:s', strtotime($v['dt_hora'])) ?></div>
            <?php } ?>
        </div>

    <?php } ?>

    <br>
    <a href="index.html"><- Novo Cadastro</a>

</body>
</html>
