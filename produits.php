<?php
namespace app\models;

use PDO;

class produits {
    public function __construct(private PDO $db) {
    } 

    public function fiche_produits(int $id): ?array
    {
        $st = $this->db->prepare('SELECT * FROM produit WHERE categorie_id = ?');
        $st->execute([$id]);
        return $st->fetch() ?: null;
    }
    
}
