1. Les personnes qui donnent des objets peuvent aussi acheter des objets, participer a des ateliers et être bénévoles, pour éviter de crééer des doublons on fusionne tout en une seule entité "personne" qui peut donc apparaitre dans plusieurs entités (avec des clés étrangères)

2. Le prix acheté et prix de vente sont dans la même entité (objet) pour éviter d'ajouter une entité vente_objet et simplifier ainsi le calcul de la remise a la vente de l'objet 

3. On est obligé de créer une entité compétence car l'énoncé indique qu'une compétence peut être partagée par plusieurs personnes et qu'une personne peut posséder plusieurs coméptences.

4. La disponibilité des bénévoles n'est pas spécifiée, sauf si on considère qu'un atelier ou une réparation est en cours et qu'un "bénévole" 