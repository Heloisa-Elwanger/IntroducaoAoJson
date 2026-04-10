# Projeto PHP com Apache

## Visão Geral
Aplicação PHP 8.4 servida pelo Apache 2.4 com PHP-FPM, rodando na porta 5000.

## Estrutura do Projeto
- `index.php` — Página inicial da aplicação
- `start.sh` — Script de inicialização (PHP-FPM + Apache)
- `apache/httpd.conf` — Configuração do Apache
- `apache/php-fpm.conf` — Configuração do PHP-FPM
- `apache/logs/` — Logs do Apache e PHP-FPM
- `apache/run/` — PIDs de processo em tempo de execução

## Tecnologias
- **PHP 8.4** com Composer
- **Apache 2.4.62** como servidor web
- **PHP-FPM** para processar arquivos PHP (via FastCGI)

## Como Funciona
1. `start.sh` é executado pelo workflow
2. PHP-FPM inicia e escuta na porta 9000 (localhost)
3. Apache inicia na porta 5000 e encaminha requisições `.php` para o PHP-FPM via mod_proxy_fcgi

## Workflow
- **Start application** — executa `bash /home/runner/workspace/start.sh`
