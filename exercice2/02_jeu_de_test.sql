USE facturation;

-- Insertion de 10 clients
lients (nom, prenom, adresse, code_postal, ville, email, telephone, date_creation) VALUES
('Martin', 'Lucas', '12 Rue de la République', '75001', 'Paris', 'lucas.martin@email.fr', '0601020304', '2026-01-15'),
('Bernard', 'Emma', '45 Avenue Jean Jaurès', '69007', 'Lyon', 'emma.bernard@email.fr', '0611223344', '2026-02-10'),
('Dubois', 'Thomas', '8 Place de la Mairie', '33000', 'Bordeaux', 'thomas.dubois@email.fr', '0622334455', '2026-03-01'),
('Thomas', 'Chloé', '104 Boulevard Victor Hugo', '44000', 'Nantes', 'chloe.thomas@email.fr', '0633445566', '2026-03-12'),
('Robert', 'Hugo', '23 Rue des Fleurs', '59000', 'Lille', 'hugo.robert@email.fr', '0644556677', '2026-04-05'),
('Richard', 'Léa', '67 Rue du Commerce', '13001', 'Marseille', 'lea.richard@email.fr', '0655667788', '2026-04-18'),
('Petit', 'Arthur', '14 Rue Saint-Jean', '31000', 'Toulouse', 'arthur.petit@email.fr', '0666778899', '2026-05-02'),
('Durand', 'Manon', '2 Bis Allée des Pins', '06000', 'Nice', 'manon.durand@email.fr', '0677889900', '2026-05-20'),
('Leroy', 'Nathan', '19 Rue Grande', '67000', 'Strasbourg', 'nathan.leroy@email.fr', '0688990011', '2026-06-11'),
('Moreau', 'Camille', '5 Rue Verte', '35000', 'Rennes', 'camille.moreau@email.fr', '0699001122', '2026-06-25');

-- Insertion de 5 factures (réparties sur au moins 3 clients : clients 1, 2, 3)
INSERT INTO factures (numero_facture, date_facture, date_echeance, client_id) VALUES
('FA-2026-0001', '2026-10-01', '2026-11-01', 1),
('FA-2026-0002', '2026-10-05', '2026-11-05', 1),
('FA-2026-0003', '2026-10-10', '2026-11-10', 2),
('FA-2026-0004', '2026-11-02', '2026-12-02', 2),
('FA-2026-0005', '2026-11-15', '2026-12-15', 3);

-- Insertion de lignes de factures (entre 1 et 3 lignes par facture)
INSERT INTO factures_lignes (facture_id, designation, quantite, prix_unitaire_ht, taux_tva) VALUES
-- FA-2026-0001 (2 lignes)
(1, 'Prestation de conseil informatique', 2, 450.00, 20.00),
(1, 'Frais de déplacement', 1, 75.00, 10.00),
-- FA-2026-0002 (1 ligne)
(2, 'Abonnement Cloud mensuel', 1, 120.00, 20.00),
-- FA-2026-0003 (3 lignes)
(3, 'Ordinateur portable Pro 15', 1, 1250.00, 20.00),
(3, 'Souris ergonomique sans fil', 2, 45.00, 20.00),
(3, 'Sacoche de transport renforcée', 1, 55.00, 20.00),
-- FA-2026-0004 (2 lignes)
(4, 'Installation réseau bureautique', 5, 95.00, 20.00),
(4, 'Câble RJ45 Cat 6 5m', 10, 8.50, 20.00),
-- FA-2026-0005 (1 ligne)
(5, 'Maintenance serveur trimestrielle', 1, 350.00, 20.00);

-- Partie C — Vérification (Requête SELECT demandée)
SELECT
	f.numero_facture AS 'Numéro de facture',
	CONCAT(c.nom, ' ', c.prenom) AS 'Client',
	SUM(fl.quantite * fl.prix_unitaire_ht) AS 'Montant total HT (€)'
FROM factures f
JOIN clients c ON f.client_id = c.id
JOIN factures_lignes fl ON fl.facture_id = f.id
GROUP BY f.id, f.numero_facture, c.nom, c.prenom;
