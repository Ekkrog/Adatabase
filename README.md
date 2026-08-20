Les 3 commandes suivantes dans le terminal permettent de créer rapidement la base de données:

Pour connaitre le container ID : `docker ps`

1. `docker compose up -d`

2. `docker exec -it <CONTAINER ID / CONTAINER NAMES> /bin/bash`

3. `psql -U <USER> -d <DataBase> -f <volumepath>`


Pour fermer le container et le vider : `docker compose down -v`