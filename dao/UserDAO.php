<?php
require_once __DIR__ . "/../config/DatabasePDO.php";
require_once __DIR__ . "/../models/User.php";

class UserDAO
{
    private PDO $conn;

    public function __construct()
    {
        $this->conn = DatabasePDO::getConnection();
    }

    private function map(array $row): User
    {
        $u = new User($row["fullname"], $row["username"], $row["email"]);
        $u->id = (int)$row["id"];
        $u->passwordHash = $row["password_hash"];
        $u->phone = $row["phone"];
        $u->address = $row["address"];
        $u->role = $row["role"];
        $u->status = (int)$row["status"];
        return $u;
    }

    private function params(User $u): array
    {
        return [
            "fullname" => $u->fullname,
            "username" => $u->username,
            "email" => $u->email,
            "phone" => $u->phone,
            "address" => $u->address,
            "role" => $u->role,
            "status" => $u->status
        ];
    }

    public function getAll(): array
    {
        $stmt = $this->conn->query("SELECT * FROM users ORDER BY id DESC");
        $list = [];
        while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
            $list[] = $this->map($row);
        }
        return $list;
    }

    public function getById(int $id): ?User
    {
        $stmt = $this->conn->prepare("SELECT * FROM users WHERE id = :id");
        $stmt->execute(["id" => $id]);
        $row = $stmt->fetch(PDO::FETCH_ASSOC);
        return $row ? $this->map($row) : null;
    }

    public function insert(User $user, string $password): bool
    {
        $sql = "INSERT INTO users
                (fullname, username, email, phone, address, role, status, password_hash)
                VALUES
                (:fullname, :username, :email, :phone, :address, :role, :status, :hash)";
        $data = $this->params($user);
        $data["hash"] = password_hash($password, PASSWORD_DEFAULT);
        return $this->conn->prepare($sql)->execute($data);
    }

    public function update(User $user, ?string $password = null): bool
    {
        $data = $this->params($user);
        $data["id"] = $user->id;
        $extra = "";
        if ($password !== null && $password !== "") {
            $extra = ", password_hash = :hash";
            $data["hash"] = password_hash($password, PASSWORD_DEFAULT);
        }
        $sql = "UPDATE users SET fullname = :fullname, username = :username,
                email = :email, phone = :phone, address = :address,
                role = :role, status = :status $extra WHERE id = :id";
        return $this->conn->prepare($sql)->execute($data);
    }

    public function delete(int $id): bool
    {
        $stmt = $this->conn->prepare("DELETE FROM users WHERE id = :id");
        $stmt->execute(["id" => $id]);
        return $stmt->rowCount() > 0;
    }
}