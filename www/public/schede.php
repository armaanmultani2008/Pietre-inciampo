<?php

require __DIR__ . '/../vendor/autoload.php';

use League\Plates\Engine;
use Model\PeopleRepository;

$template = new Engine(__DIR__ . '/../templates', 'tpl');

echo $template->render('schede', [
    'titolo'  => 'Le persone',
    'persone' => PeopleRepository::getPeople(),
]);