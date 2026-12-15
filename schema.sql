CREATE TABLE IF NOT EXISTS categorie (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom TEXT NOT NULL
);

INSERT INTO categorie (nom) VALUES ('Men''s'), ('Women''s'), ('Kid''s');

CREATE TABLE IF NOT EXISTS produit (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom TEXT NOT NULL,
    prix REAL NOT NULL,
    description TEXT NOT NULL,
    note INTEGER CHECK(note BETWEEN 1 AND 5),
    photo TEXT NOT NULL DEFAULT 'default.jpg',
    categorie_id INTEGER NOT NULL,
    FOREIGN KEY (categorie_id) REFERENCES categorie(id)
);

-- Insertion des données de test adaptées à vos colonnes exactes
INSERT INTO produit (nom, prix, description, note, photo, categorie_id) VALUES 
('Classic Spring Jacket', 75.00, 'Veste légère parfaite pour la mi-saison avec coupe ajustée.', 5, 'men-01.jpg', 1),
('Air Force 1 X', 90.00, 'Baskets urbaines confortables et résistantes pour tous les jours.', 4, 'men-02.jpg', 1),
('New Green Dress', 65.00, 'Robe élégante et fluide conçue en coton biologique.', 5, 'women-01.jpg', 2),
('School Collection Set', 45.00, 'Ensemble complet doux et pratique pour les enfants.', 4, 'kid-01.jpg', 3);
