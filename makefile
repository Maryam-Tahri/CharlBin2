install:
	bin/composer install

start:
	php -S localhost:8080

test:
	# cd tst && ../vendor/bin/phpunit
	./vendor/bin/phpunit tst
lint:
	find . -type f -name '*.php' -not -path './vendor/*' -exec php -l {} \;
	php vendor/squizlabs/php_codesniffer/bin/phpcs --standard=PSR12 --extensions=php ./lib/
	php vendor/phpmd/phpmd/src/bin/phpmd ./lib ansi codesize,unusedcode,naming