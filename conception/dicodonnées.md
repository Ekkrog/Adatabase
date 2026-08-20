
| nom | description | type | taille | contraintes | remarques |
| --- | ----------- | ---- | ------ | ----------- | --------- |
| personne_id | identifiant personne | entier | - | clé primaire |  |
| nomPersonne | nom | texte | 100 | obligatoire | - |
| telephone | telephone | texte | 20 | obligatoire | - |
| estAdherent | est adherent ou po | boolean | obligatoire | - | - |
| date_adhesion | date adhesion | date | - | optionnel | obligatoire si estAdherent = oui |
|  |  |  |  |  |  |
| competence_id | identifiant competence | entier | - | clé primaire | - |
| competence | nom compétence | texte | 50 | optionnel | - |
|  |  |  |  |  |  |
| depot_id | identifiant depot | entier | - | clé primaire | - |
| date_depot | date du depot | date | - | obligaotire | - |
| type_depot | mode de depot | ENUM | - | obligatoire | boutique/domicile |
|  |  |  |  |  |  |
| objet_id | identifiant objet | entier | - | clé primaire | - |
| description_objet | description objet | texte | 200 | obligatoire | - |
| categorie_objet | catégorie objet | ENUM | - | obligatoire | mobilier/electroménager/livres/vaisselle/textile/jouets/bricolage |
| etat_objet | etat constaté objet | ENUM | - | obligatoire | bon état/à réparer/hors service |
| statut_objet | statut objet | ENUM | - | obligatoire | arrivé/en réparation/en rayon/vendu/recyclé |
| historique_statut | date de changement de statut | date | 
| poids_kg | poids objet | décimal | 6,2 | obligatoire | - |
| prix_affiche | prix affiché | décimal | 6,2 | optionnel | sup a 0 |
| prix_vente | prix de vente | décimal | 6,2 | optionnel | sup a 0 |
|  |  |  |  |  |  |
| reparation_id | identifiant reparation | entier | clé primaire | - |
| date_reparation | date de la réparation | date | 20 | obligatoire | - | 
| duree_reparation | duree réparation | decimal | 5,2 | obligatoire | doit être sup a 0 | 
| resultat | resultat de la réparation | ENUM | - | obligatoire | réussie/échouée | 
|  |  |  |  |  |  |
| vente_id | identifiant de vente | entier | - | clé primaire | - | 
| date_vente | date de la vente | date | 20 | obligatoire | - |
| mode_paiement | mode de paiement | type | - | obligatoire | espèce/carte/chèque |
|  |  |  |  |  |  |
| atelier_id | idnetifiant atelier | entier | - | clé primaire | - | 
| titre_atelier | titre atelier | texte | 100 | obligatoire | - |
| date_atelier | date atelier | date | - | obligatoire | - |
| duree_atelier | duree atelier | décimal | 4,2 | obligatoire | doit être sup a 0 |
| nb_places | nombre de places | entier | obligatoire | - |
|  |  |  |  |  |  |
| inscription_id | identifiant inscription | entier | clé primaire | - |
| date_inscription | date d'inscription | date | 20 | obligatoire | - |
| presence | presence ou non | boolean | - | obligatoire | oui/non |



