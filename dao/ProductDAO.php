<?php
require_once __DIR__ . "/../config/DatabasePDO.php";
require_once __DIR__ . "/../models/Product.php";

class ProductDAO
{
    private PDO $conn;

    public function __construct()
    {
        $this->conn = DatabasePDO::getConnection();
    }

    public function getAll(): array
    {
        $stmt = $this->conn->query("SELECT * FROM products ORDER BY id DESC");
        $list = [];
        while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
            $p = new Product($row["name"], (int)$row["category_id"]);
            $p->id = (int)$row["id"];
            $p->brandId = $row["brand_id"] !== null ? (int)$row["brand_id"] : null;
            $p->sku = $row["sku"];
            $p->price = (float)$row["price"];
            $p->quantity = (int)$row["quantity"];
            $p->status = (int)$row["status"];
            $list[] = $p;
        }
        return $list;
    }
}