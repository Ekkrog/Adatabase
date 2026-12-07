Avant la première utilisation, copier `.env.example` en `.env` et y choisir ses identifiants (`cp .env.example .env`). Le fichier `.env` n'est pas versionné.

Les 3 commandes suivantes dans le terminal permettent de créer rapidement la base de données:

Pour connaitre le container ID : `docker ps`

1. `docker compose up -d`

2. `docker exec -it <CONTAINER ID / CONTAINER NAMES> /bin/bash`

3. `psql -U <POSTGRES_USER> -d <POSTGRES_DB> -f <volumepath>` (valeurs du fichier `.env`)


Pour fermer le container et le vider : `docker compose down -v`