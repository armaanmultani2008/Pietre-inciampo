<?php

require __DIR__ . '/../vendor/autoload.php';

use League\Plates\Engine;
use Model\PeopleRepository;

$template = new Engine(__DIR__ . '/../templates', 'tpl');
$id = (int) ($_GET['id'] ?? 0);
$persona = PeopleRepository::getPeopleByID($id);

echo $template->render('scheda', [
    'titolo'  => $persona['nome'] . ' ' . $persona['cognome'],
    'persona' => $persona,
]);