<?php
$immagini = $persona['immagini'];
$ritratto = $immagini['ritratto'] ?? null;
$altre = [];
foreach ($immagini as $tipo => $img) {
    if ($tipo !== 'ritratto') {
        $altre[$tipo] = $img;
    }
}
$nomeCompleto = $persona['nome'] . ' ' . $persona['cognome'];
?>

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
    <article class="scheda">
        <h2><?= $this->e($nomeCompleto) ?></h2>

        <section class="galleria">
            <?php if ($ritratto) { ?>
            <a href="#img-ritratto">
                <img class="grande" src="<?= $this->e($ritratto['src']) ?>" alt="<?= $this->e($ritratto['descrizione']) ?>">
            </a>
            <?php } else { ?>
            <div class="grande vuota">Ritratto non disponibile</div>
            <?php } ?>

            <div class="miniature">
                <?php foreach ($altre as $tipo => $img) { ?>
                <a href="#img-<?= $this->e($tipo) ?>">
                    <img src="<?= $this->e($img['src']) ?>" alt="<?= $this->e($img['descrizione']) ?>">
                </a>
                <?php } ?>
            </div>
        </section>

        <section>
            <h3>Dati</h3>
            <dl>
                <dt>Nato/a</dt>
                <dd><?= $this->e($persona['luogo_nascita']) ?>, il <?= $persona['data_nascita']->format('d/m/Y') ?></dd>
                <dt>Morto/a</dt>
                <dd><?= $this->e($persona['luogo_morte']) ?>, il <?= $persona['data_morte']->format('d/m/Y') ?></dd>
                <dt>Causa del decesso</dt>
                <dd><?= $this->e($persona['causa_decesso']) ?></dd>
                <dt>Trasporto</dt>
                <dd><?= $this->e($persona['trasporto']) ?></dd>
                <dt>Tipo di prigioniero</dt>
                <dd><?= $this->e($persona['tipo_prigioniero']) ?></dd>
            </dl>
        </section>

        <section>
            <h3>La storia</h3>
            <?php foreach (explode("\n", str_replace(["\r\n", "\r"], "\n", $persona['biografia'])) as $riga) { ?>
            <?php if (trim($riga) !== '') { ?>
            <p><?= $this->e(trim($riga)) ?></p>
            <?php } ?>
            <?php } ?>
        </section>

        <section>
            <h3>La pietra</h3>
            <p>
                <?= $this->e($persona['pietra']['indirizzo']) ?>, <?= $this->e($persona['pietra']['comune']) ?>
                · posata il <?= $this->e($persona['pietra']['data_posa']) ?>
            </p>
            <blockquote class="iscrizione"><?= nl2br($this->e($persona['pietra']['iscrizione'])) ?></blockquote>
            <?php if (!empty($persona['pietra']['nota'])) { ?>
            <p><?= $this->e($persona['pietra']['nota']) ?></p>
            <?php } ?>
        </section>

        <p><a href="/schede.php">← Tutte le persone</a></p>
    </article>
</main>

<?php foreach ($immagini as $tipo => $img) { ?>
<a class="lightbox" id="img-<?= $this->e($tipo) ?>" href="#">
    <img src="<?= $this->e($img['src']) ?>" alt="<?= $this->e($img['descrizione']) ?>">
    <span><?= $this->e($img['descrizione']) ?> (clicca per chiudere)</span>
</a>
<?php } ?>

<?= $this->insert('footer') ?>
</body>
</html>