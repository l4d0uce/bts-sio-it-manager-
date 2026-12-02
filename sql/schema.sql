
CREATE DATABASE gestion_parc_informatique;

USE gestion_parc_informatique;

-- =====================================
-- 1. TABLE SITE
-- =====================================

CREATE TABLE SITE (
    Code_site VARCHAR(20) PRIMARY KEY,
    Nom_site VARCHAR(100) NOT NULL,
    Ville VARCHAR(100) NOT NULL,
    Adresse VARCHAR(255)
);

-- =====================================
-- 2. TABLE SERVICE
-- =====================================

CREATE TABLE SERVICE (
    Code_service VARCHAR(20) PRIMARY KEY,
    Nom_service VARCHAR(100) NOT NULL,
    Budget_annuel DECIMAL(12,2)
);

-- =====================================
-- 3. TABLE CATEGORIE
-- =====================================

CREATE TABLE CATEGORIE (
    Id_categorie INT AUTO_INCREMENT PRIMARY KEY,
    Libelle VARCHAR(100) NOT NULL,
    Duree_amortissement_ans INT
);

-- =====================================
-- 4. TABLE FOURNISSEUR
-- =====================================

CREATE TABLE FOURNISSEUR (
    Id_fournisseur INT AUTO_INCREMENT PRIMARY KEY,
    Raison_sociale VARCHAR(150) NOT NULL,
    Contact_email VARCHAR(150),
    Tel_fournisseur VARCHAR(20),
    Delai_livraison_jour INT
);

-- =====================================
-- 5. TABLE COLLABORATEUR
-- =====================================

CREATE TABLE COLLABORATEUR (
    Num_matr INT PRIMARY KEY,
    Email VARCHAR(150) NOT NULL UNIQUE,
    Nom VARCHAR(100) NOT NULL,
    Prenom VARCHAR(100) NOT NULL,
    Tel VARCHAR(20),
    Date_embauche DATE,
    Code_site VARCHAR(20) NOT NULL,
    Code_service VARCHAR(20) NOT NULL,

    FOREIGN KEY (Code_site)
        REFERENCES SITE(Code_site),

    FOREIGN KEY (Code_service)
        REFERENCES SERVICE(Code_service)
);

-- =====================================
-- 6. TABLE EQUIPEMENT
-- =====================================

CREATE TABLE EQUIPEMENT (
    Num_serie VARCHAR(100) PRIMARY KEY,
    Marque VARCHAR(100),
    Modele VARCHAR(100),
    Date_achat DATE,
    Prix_HT DECIMAL(12,2),
    Date_fin_garantie DATE,
    Etat VARCHAR(50),
    Id_categorie INT NOT NULL,
    Id_fournisseur INT NOT NULL,

    FOREIGN KEY (Id_categorie)
        REFERENCES CATEGORIE(Id_categorie),

    FOREIGN KEY (Id_fournisseur)
        REFERENCES FOURNISSEUR(Id_fournisseur)
);

-- =====================================
-- 7. TABLE LOGICIEL
-- =====================================

CREATE TABLE LOGICIEL (
    Id_logiciel INT AUTO_INCREMENT PRIMARY KEY,
    Nom_logiciel VARCHAR(150) NOT NULL,
    Editeur VARCHAR(100),
    Version VARCHAR(50),
    Type_licence VARCHAR(100)
);

-- =====================================
-- 8. TABLE TICKET
-- =====================================

CREATE TABLE TICKET (
    Num_ticket INT AUTO_INCREMENT PRIMARY KEY,
    Date_ouverture DATETIME NOT NULL,
    Descrip_panne TEXT,
    Niveau_urgence VARCHAR(50),
    Statut VARCHAR(50),
    Date_cloture DATETIME,
    Num_matr INT NOT NULL,
    Num_serie VARCHAR(100) NOT NULL,

    FOREIGN KEY (Num_matr)
        REFERENCES COLLABORATEUR(Num_matr),

    FOREIGN KEY (Num_serie)
        REFERENCES EQUIPEMENT(Num_serie)
);

-- =====================================
-- 9. TABLE ATTRIBUER
-- =====================================

CREATE TABLE ATTRIBUER (
    Num_matr INT NOT NULL,
    Num_serie VARCHAR(100) NOT NULL,
    Date_Attribution DATE NOT NULL,
    Date_Restitution DATE,

    PRIMARY KEY (Num_matr, Num_serie, Date_Attribution),

    FOREIGN KEY (Num_matr)
        REFERENCES COLLABORATEUR(Num_matr),

    FOREIGN KEY (Num_serie)
        REFERENCES EQUIPEMENT(Num_serie)
);

-- =====================================
-- 10. TABLE INSTALLER
-- =====================================

CREATE TABLE INSTALLER (
    Num_serie VARCHAR(100) NOT NULL,
    Id_logiciel INT NOT NULL,
    Date_installation DATE NOT NULL,
    Cle_licence VARCHAR(255),

    PRIMARY KEY (Num_serie, Id_logiciel, Date_installation),

    FOREIGN KEY (Num_serie)
        REFERENCES EQUIPEMENT(Num_serie),

    FOREIGN KEY (Id_logiciel)
        REFERENCES LOGICIEL(Id_logiciel)
);
