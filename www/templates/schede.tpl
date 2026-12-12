<!doctype html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= $this->e($titolo) ?> - Pietre d'inciampo a Brescia</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
<?= $this->insert('navbar') ?>

<main>
    <h2>Le persone ricordate</h2>
    <ul class="elenco">
        <?php foreach ($persone as $id => $persona): ?>
        <li>
            <a href="/scheda.php?id=<?= (int) $id ?>"><?= $this->e($persona['nome'] . ' ' . $persona['cognome']) ?></a>
            <span>
                <?= $persona['data_nascita']->format('Y') ?> - <?= $persona['data_morte']->format('Y') ?>
                · <?= $this->e($persona['pietra']['comune']) ?>
            </span>
        </li>
        <?php endforeach; ?>
    </ul>
</main>

<?= $this->insert('footer') ?>
</body>
</html>