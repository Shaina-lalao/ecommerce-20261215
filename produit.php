<?php
namespace app\models;

use PDO;

class produit{
    public function produits_par_categorie($idCategorie): ?array
    {
        $sql= $this->db->prepare('SELECT * FROM categorie cat JOIN produit pro ON cat.id = pro.categorie_id WHERE cat.id= ?');
        $sql->execute([$idCategorie]);
        return $sql->fetch() ?: null;
    }
}