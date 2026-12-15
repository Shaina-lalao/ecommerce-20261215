CREATE TABLE categorie (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom TEXT NOT NULL
);

INSERT INTO categorie (nom) VALUES ('Men''s'), ('Women''s'), ('Kid''s');

CREATE TABLE produit(
    id INTEGER AUTO_INCREMENT PRIMARY KEY,
    nom TEXT NOT NULL,
    prix REAL NOT NULL,
    description TEXT NOT NULL,
    note INTEGER CHECK(note BETWEEN 1 AND 5),
    photo TEXT NOT NULL DEFAULT 1,
    categorie_id INTEGER NOT NULL,

    FOREIGN KEY (categorie_id) REFERENCES categorie(id)
);

