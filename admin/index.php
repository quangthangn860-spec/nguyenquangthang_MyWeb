<?php
require_once __DIR__ . "/../config/app.php";
require_once PROJECT_ROOT . "/controllers/admin/DashboardController.php";

$page = $_GET["page"] ?? "dashboard";

switch ($page) {
    case "dashboard":
        $controller = new DashboardController();
        $controller->index();
        break;
    default:
        http_response_code(404);
        echo "Trang không tồn tại.";
        break;
}