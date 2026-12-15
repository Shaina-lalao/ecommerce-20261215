<?php
namespace app\models;

use PDO;

class produits {
    public function __construct(private PDO $db) {
    } 

    // Fiche du produit
    public function fiche_produits(int $id): ?array
    {
        $st = $this->db->prepare('SELECT * FROM produit WHERE categorie_id = ?');
        $st->execute([$id]);
        return $st->fetch() ?: null;
    }
    
    // Modification du produit 
    public function update ( string $id , string $nom , string $prix , string $description , string $note, string $photo , string $categorie_id ): void {
        $requete= $this->db->prepare('UPDATE produit SET nom = ? , prix = ? , description = ? , note = ?, photo = ? , categorie_id = ? WHERE id = ?');
        $etudiant = [ $nom , $prix , $description , $note , $photo , $id ];
        $requete -> execute($etudiant);
    }
}
