<?php

$finder = (new PhpCsFixer\Finder())
    ->in(__DIR__ . '/lib')  // Adapte au dossier de ton projet
    ->exclude('vendor')
;

return (new PhpCsFixer\Config())
    ->setRules([
        '@PSR12' => true,
        'array_syntax' => ['syntax' => 'short'],
        'no_unused_imports' => true,
    ])
    ->setFinder($finder)
;
