create database commerce;
use commerce;

create table produit(
    id      INTEGER PRIMARY KEY auto_increment,
    nom     TEXT NOT NULL,
    prix    REAL,
    descriptions   TEXT     CHECK (note BETWEEN 1 AND 5),
    note    INTEGER,
    photo   TEXT,   
    categorie_id    INTEGER,
    FOREIGN KEY (categorie_id) REFERENCES categorie(id)
);

INSERT INTO produit (nom, prix, description, note, photo, categorie_id) VALUES
('Chemise ', 29.90, 'Chemise en coton, coupe droite.', 4, 'men-01.jpg', 1),
('Jean ', 49.00, 'Jean stretch bleu foncé.',  5, 'men-02.jpg', 1),
('Veste ', 79.50, 'Veste mi-saison déperlante.', 3, 'men-03.jpg', 1);

create table categorie(
    id      INTEGER PRIMARY KEY auto_increment,
    nom        TEXT
);

insert into categorie('men','women','kid');