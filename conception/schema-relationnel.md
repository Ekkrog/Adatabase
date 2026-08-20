competence(<code style="color:green">id</code>, nom_competence)
R1

personne(<code style="color:green">id</code>, nomPersonne, telephone, estAdherent, estBenevole, date_adhesion) 
R1

competencePersonne(<code style="color:violet">#personne_id</code><code style="color:red">,</code><code style="color:violet">#competence_id</code>) 
R3

depot(<code style="color:green">id</code>, date_depot, type_depot, <code style="color:violet"> #personne_id</code>)
R2

objet(<code style="color:green">id</code>, description_objet, categorie_objet, etat_objet, statut_objet, historique_objet, poids_kg, prix_affiche, prix_vente, <code style="color:violet"> #depot_id</code>, <code style="color:violet"> #vente_id</code>)
R2

reparation(<code style="color:green">id</code>, date_reparation, duree_reparation, resultat,<code style="color:violet">#objet_id</code> <code style="color:violet">#personne_id</code>)
R2

vente(<code style="color:green">id</code>, date_vente, mode_paiement)
R1

atelier(<code style="color:green">id</code>, titre_atelier, date_atelier, duree_atelier, nb_places <code style="color:violet">#personne_id</code>)
R2

inscription(<code style="color:green">id</code>, date_inscription, presence  <code style="color:violet">#personne_id</code> <code style="color:violet">#atelier_id</code>)
R2




<!-- Alternative -->

<!-- competence(<code style="color:green">id</code>, nom_competence)
R1

benevole(<code style="color:green">id</code>, nom_benevole)
R1

competenceBenevole(<code style="color:violet">#benevole_id</code><code style="color:red">,</code><code style="color:violet">#competence_id</code>) 
R3

atelier(<code style="color:green">id</code>, titre_atelier, date_atelier, duree_atelier, nb_places <code style="color:violet">#benevole_id</code>)
R2

inscription(<code style="color:green">id</code>, date_inscription, presence  <code style="color:violet">#personne_id</code> <code style="color:violet">#atelier_id</code>)
R2

personne(<code style="color:green">id</code>, nomPersonne, telephone, estAdherent, estBenevole, date_adhesion) 
R1

depot(<code style="color:green">id</code>, date_depot, type_depot, <code style="color:violet"> #personne_id</code>)
R2

reparation(<code style="color:green">id</code>, date_reparation, duree_reparation, resultat,<code style="color:violet">#objet_id</code> <code style="color:violet">#personne_id</code>)
R2

objet(<code style="color:green">id</code>, description_objet, categorie_objet, etat_objet, statut_objet, historique_objet, poids_kg, prix_affiche, prix_vente, <code style="color:violet"> #depot_id</code>, <code style="color:violet"> #vente_id</code>)
R2

vente(<code style="color:green">id</code>, date_vente, mode_paiement)
R1 -->