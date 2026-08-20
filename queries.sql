-- Combien d'objets avons-nous reçus le mois dernier, et quel poids total ?

SELECT count(historique_objet), sum(poids_kg) poids FROM objet
WHERE historique_objet >= '2026-07-01' AND historique_objet < '2026-08-01';

-- Quels objets sont actuellement en rayon, et depuis combien de temps ?

SELECT description_objet, historique_objet FROM objet
WHERE statut_objet = 'en rayon';

-- Quelle catégorie se vend le mieux ? Laquelle rapporte le plus ?

SELECT count(id), categorie_objet from objet
GROUP BY categorie_objet
ORDER BY categorie_objet;

SELECT sum(prix_vente) ca, categorie_objet FROM objet
GROUP BY categorie_objet
ORDER BY sum(prix_vente) DESC;


-- Combien d'heures de bénévolat ont été consacrées à la réparation cette année ?

SELECT sum(duree_reparation) FROM reparation;

-- Quel est le taux de réussite des réparations, par bénévole et globalement ?

SELECT DISTINCT nompersonne , 100* COUNT(*) FILTER (WHERE resultat = 'réussie') / COUNT(*) taux FROM reparation
JOIN personne ON reparation.personne_id = personne.id
GROUP BY nompersonne;

SELECT ROUND(100.0* COUNT(*) FILTER (WHERE resultat = 'réussie') / COUNT(*) ,2) FROM reparation;

-- Quelles personnes nous ont fait plus de trois dépôts ?

SELECT personne_id, count(personne_id) FROM depot
GROUP BY personne_id
HAVING count(personne_id) >= 3
ORDER BY count(personne_id) DESC;

-- Quel poids total avons-nous détourné de la déchetterie (tout ce qui n'est pas recyclé) ?

SELECT SUM(poids_kg) FROM objet
WHERE statut_objet != 'recyclé';

-- Quel est le taux de présence réelle sur nos ateliers ?

SELECT ROUND(100.0*COUNT(*) FILTER (WHERE presence = true) / COUNT(*), 2) FROM inscription;

-- Quels bénévoles ont la compétence « électricité » et sont disponibles pour animer un atelier ?

SELECT nom_competence, nompersonne  FROM competence
JOIN competencepersonne ON competence.id = competencepersonne.competence_id
JOIN personne ON competencepersonne.personne_id = personne.id
WHERE nom_competence = 'electricite';

-- Quels objets sont en rayon depuis plus de six mois et devraient être sortis ?

SELECT description_objet, historique_objet, statut_objet FROM objet 
WHERE historique_objet < '2026-02-18' AND statut_objet != 'recyclé';