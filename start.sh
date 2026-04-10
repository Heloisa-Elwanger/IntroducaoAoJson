#!/bin/bash
set -e

mkdir -p /home/runner/workspace/apache/logs
mkdir -p /home/runner/workspace/apache/run

echo "Iniciando PHP-FPM..."
php-fpm --fpm-config /home/runner/workspace/apache/php-fpm.conf &
PHP_FPM_PID=$!

sleep 1

echo "Iniciando Apache na porta 5000..."
httpd -f /home/runner/workspace/apache/httpd.conf -DFOREGROUND &
HTTPD_PID=$!

echo "Servidor iniciado! Apache rodando na porta 5000."

wait $HTTPD_PID
