-- Active: 1786974761736@@127.0.0.1@5434
-- Active: 1786974761736@@127.0.0.1@5434

CREATE TYPE paiement AS ENUM ('espèces', 'carte', 'chèque');
CREATE TYPE type_depot AS ENUM ('boutique', 'domicile');
CREATE TYPE categorie AS ENUM ('mobilier','electromenager', 'livres', 'vaisselle', 'textile', 'jouets','bricolage', 'high-tech');
CREATE TYPE etat AS ENUM ('bon état', 'à réparer', 'hors service');
CREATE TYPE statut AS ENUM ('arrivé', 'en réparation', 'en rayon', 'vendu', 'recyclé');
CREATE TYPE resultat AS ENUM ('réussie', 'échouée');


CREATE TABLE competence (
    id SERIAL PRIMARY KEY, 
    nom_competence VARCHAR(50) NOT NULL
);

CREATE TABLE personne (
    id SERIAL PRIMARY KEY,
    nomPersonne VARCHAR(50) NOT NULL,
    telephone INT NOT NULL,
    estAdherent BOOLEAN DEFAULT FALSE,
    estBenevole BOOLEAN DEFAULT FALSE,
    date_adhesion DATE NOT NULL
);


CREATE TABLE vente (
    id SERIAL PRIMARY KEY,
    date_vente DATE NOT NULL,
    paiement paiement NOT NULL
);

CREATE TABLE competencePersonne (
    competence_id INT REFERENCES competence(id) NOT NULL,
    personne_id INT REFERENCES personne(id) NOT NULL,
    FOREIGN KEY (competence_id) REFERENCES competence(id) ON DELETE CASCADE,
    FOREIGN KEY (personne_id) REFERENCES personne(id) ON DELETE CASCADE
);

CREATE TABLE atelier (
    id SERIAL PRIMARY KEY,
    titre_atelier VARCHAR(50) NOT NULL,
    date_atelier DATE NOT NULL, 
    duree_atelier INT NOT NULL,
    nb_places INT NOT NULL,
    personne_id INT NOT NULL,
    FOREIGN KEY (personne_id) REFERENCES personne(id)
);

CREATE TABLE depot (
    id SERIAL PRIMARY KEY,
    date_depot DATE NOT NULL,
    type_depot type_depot NOT NULL,
    personne_id INT NOT NULL,
    FOREIGN KEY (personne_id) REFERENCES personne(id)
);

CREATE TABLE objet (
    id SERIAL PRIMARY KEY,
    description_objet VARCHAR,
    categorie_objet categorie NOT NULL,
    etat_objet etat NOT NULL,
    statut_objet statut NOT NULL,
    historique_objet DATE NOT NULL,
    poids_kg INT NOT NULL,
    prix_affiche INT NOT NULL,
    prix_vente INT,
    depot_id INT NOT NULL,
    vente_id INT,
    FOREIGN KEY (depot_id) REFERENCES depot(id),
    FOREIGN KEY (vente_id) REFERENCES vente(id)
);

CREATE TABLE inscription (
    id SERIAL PRIMARY KEY,
    date_inscription DATE NOT NULL,
    presence BOOLEAN DEFAULT FALSE,
    personne_id INT NOT NULL,
    atelier_id INT NOT NULL,
    FOREIGN KEY (personne_id) REFERENCES personne(id),
    FOREIGN KEY (atelier_id) REFERENCES atelier(id)
);

CREATE TABLE reparation (
    id SERIAL PRIMARY KEY,
    date_reparation DATE NOT NULL,
    duree_reparation INT NOT NULL,
    resultat resultat NOT NULL,
    objet_id INT NOT NULL,
    personne_id INT NOT NULL,
    FOREIGN KEY (objet_id) REFERENCES objet(id),
    FOREIGN KEY (personne_id) REFERENCES personne(id)
);



