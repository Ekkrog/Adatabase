Après avoir relancé la machine avec 
`docker compose up -d`

Les 3 commandes suivantes dans le terminal permettent de créer rapidement la base de données:

Pour connaitre le container ID : `docker ps`

1. docker exec -it <CONTAINER ID / CONTAINER NAMES> /bin/bash 

2. psql -U <USER> -d <DataBase>

3. CREATE TABLE utilisateur (id SERIAL PRIMARY KEY, nom VARCHAR(50) NOT NULL, prenom VARCHAR(50) NOT NULL, ...);