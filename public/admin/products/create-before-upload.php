<?php

require_once '/var/www/src/config/auth.php';
requireEmployeeRole(['admin']);

header('Location: /admin/products/create.php');
exit;
