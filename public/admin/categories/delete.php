<?php

require_once '/var/www/src/config/auth.php';
requireEmployeeRole(['admin']);

header('Location: /admin/categories/?fixed=1');
exit;
