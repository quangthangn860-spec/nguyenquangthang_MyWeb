<?php
require_once __DIR__ . "/../config/DatabasePDO.php";
require_once __DIR__ . "/../models/Category.php";

class CategoryDAO
{
    private PDO $conn;

    public function __construct()
    {
        $this->conn = DatabasePDO::getConnection();
    }

    // Đổi 1 dòng dữ liệu thành đối tượng Category
    private function map(array $row): Category
    {
        $c = new Category($row["name"]);
        $c->id = (int)$row["id"];
        $c->slug = $row["slug"];
        $c->description = $row["description"];
        $c->image = $row["image"];
        $c->status = (int)$row["status"];
        $c->createdAt = $row["created_at"];
        $c->updatedAt = $row["updated_at"];
        return $c;
    }

    public function getAll(): array
    {
        $stmt = $this->conn->query("SELECT * FROM categories ORDER BY id DESC");
        $list = [];
        while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
            $list[] = $this->map($row);
        }
        return $list;
    }

    public function getById(int $id): ?Category
    {
        $stmt = $this->conn->prepare("SELECT * FROM categories WHERE id = :id");
        $stmt->execute(["id" => $id]);
        $row = $stmt->fetch(PDO::FETCH_ASSOC);
        return $row ? $this->map($row) : null;
    }

    public function insert(Category $category): bool
    {
        $sql = "INSERT INTO categories (name, slug, description, status)
                VALUES (:name, :slug, :description, :status)";
        $stmt = $this->conn->prepare($sql);
        return $stmt->execute([
            "name" => $category->name,
            "slug" => $category->slug,
            "description" => $category->description,
            "status" => $category->status
        ]);
    }

    public function update(Category $category): bool
    {
        $sql = "UPDATE categories
                SET name = :name, slug = :slug,
                    description = :description, status = :status
                WHERE id = :id";
        $stmt = $this->conn->prepare($sql);
        return $stmt->execute([
            "name" => $category->name,
            "slug" => $category->slug,
            "description" => $category->description,
            "status" => $category->status,
            "id" => $category->id
        ]);
    }

    public function delete(int $id): bool
    {
        $stmt = $this->conn->prepare("DELETE FROM categories WHERE id = :id");
        $stmt->execute(["id" => $id]);
        return $stmt->rowCount() > 0;
    }
}