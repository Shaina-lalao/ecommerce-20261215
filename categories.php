<?php
namespace app\models;

use PDO;

class Categorie {
    public function __construct(private PDO $db) {
    } 

    public function liste_categories(): array
    {
        return $this->db->query('SELECT * FROM categorie')->fetchAll();
    }
    
    
}
